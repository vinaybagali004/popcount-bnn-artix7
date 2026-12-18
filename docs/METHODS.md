# Methods notes

Procedural details of the study that complement Section 4 of the article. Commands are run from the package root.

## 1. Design generation

`gen/gen_popcount.py N [--layers L]` writes, for each of the five styles:

- `pc_<style>_<N>.v`: the popcount (inputs `x[N-1:0]`, output `y`, W = floor(log2 N) + 1 bits);
- `top_<style>_<N>.v`: a wrapper with input and output registers, so that Fmax is a register-to-register figure;
- `tb_power_top_<style>_<N>.v`: random-stimulus testbench for the SAIF step (about 50% toggle rate, 4000 cycles);
- `tb_popcount_<N>.v`: one self-checking testbench comparing all five styles with a software count.

All structural styles use the cells of `rtl/cells.v` (half adder, full adder, 4:2 compressor built from two cascaded
full adders, ripple-carry adder). In the 4:2 stages the `cout` of a compressor in column c is the `cin` of the next
compressor in column c + 1 of the same stage; `c42` pads incomplete groups of three with a zero input, the hybrid
leaves them to the 3:2 phase. The hybrid applies `--layers` 4:2 stages (default 2), then 3:2 stages until every
column holds at most two bits, then one `+`.

Cells in the generated netlists (counted from the files in `rtl/`; Table 3 of the article):

| N | rca (adders) | csa (FA) | c42 (4:2) | hybrid (4:2 + FA) |
|---|---|---|---|---|
| 16 | 15 | 11 | 9 | 7 + 3 |
| 32 | 31 | 26 | 20 | 14 + 7 |
| 64 | 63 | 57 | 44 | 28 + 22 |
| 128 | 127 | 120 | 90 | 56 + 53 |
| 256 | 255 | 247 | 187 | 112 + 116 |

The generated N = 16 hybrid follows the same three-phase architecture as the 16-input design of the authors' earlier
conference paper but is not cell-for-cell identical to it.

## 2. Functional verification

`./verification/run_icarus.sh` re-runs every check (logs in `verification/icarus/`): N = 16 exhaustively; N = 32,
64, 100, 128 and 256 with all-zero, all-one, single-bit, walking-ones and 50,000 random vectors; the layer sweep at
N = 64 and 256; and the processing element with the hybrid and beh popcount on 300 random 200-input neurons.
`verification/vivado_xsim/run_pe_xsim.sh` (or `.ps1`) repeats the PE check in Vivado xsim.

## 3. Implementation flow and fairness rules

`scripts/one2.tcl` performs one run: out-of-context `synth_design` for `xc7a100tcsg324-1` with the chosen
`-flatten_hierarchy`, default `opt_design`, then `place_design` and `route_design` with the strategy's directives.
It counts LUT*, FD* and CARRY4 cells in the routed netlist, reads the slack and `LOGIC_LEVELS` of the worst setup
path, writes `util.rpt`, `timing.rpt` and `power.rpt` (power in mW), and appends one row to `results_all.csv`.

The same rules apply to every style:

- same part, Vivado version, constraint file (one `create_clock` on `clk`) and strategy list;
- the clock period depends only on N, never on the style;
- no manual placement, no per-style constraints or synthesis options;
- Fmax = 1000 / (T − WNS) MHz.

| Strategy | Placer directive | Router directive |
|---|---|---|
| S1 | Default | Default |
| S2 | Explore | Explore |
| S3 | AltSpreadLogic_high | Default |
| S4 | ExtraTimingOpt | MoreGlobalIterations |
| S5 | WLDrivenBlockPlacement | AggressiveExplore |

E1 uses S1–S5; E2 and E3 use S1–S3. Drivers: `scripts/sweep.ps1` (Windows) or `scripts/run_all.sh` (Linux); both
skip rows already present in `results_all.csv`. `scripts/one.tcl <style> <N> [T]` is a shortcut for a single S1 run
(row label `Q`).

## 4. Clock periods

The periods in `scripts/periods.csv` (3.0, 4.0, 5.0, 6.5 and 8.0 ns for N = 16–256) were fixed from a one-strategy
pilot and used unchanged for all styles and strategies. `results/results_pilot.csv` holds the S1 pilot at these
periods (identical to the E1 S1 rows) and the determinism repeat `E0`.

`python analysis/collect2.py calibrate --csv results/results_pilot.csv` applies the calibration rule of the kit
(slowest style between −0.5 and 0 ns of slack). At the final periods the slowest style ends at −0.22 ns at N = 16
and between −1.2 and −2.0 ns at N = 32–256, so the rule reports N = 32–256 as tighter than its target. The largest
negative slack in E1 is −1.406 ns (c42, N = 32, S1), 35% of T. Every Fmax value is computed with the same formula and
the same period for all styles at a given N.

## 5. Hierarchy study (E2) and layer sweep (E3)

E2 repeats E1 with `-flatten_hierarchy none`, so the tool cannot optimise across cell boundaries. E3 implements the
hybrid with L = 0, 1, 2 and 3 (L = 0 is the CSA-only tree, L = 2 the default hybrid) at N = 64 and 256, from
`rtl_L<L>/`.

## 6. Power

E1–E3: vectorless `report_power` at the target clock (default activity, confidence Medium), reported in mW with the
tool's 1 mW resolution.

E4 (rows `P1` and `P2`): at N = 64 every style is implemented at 7.0 ns, where all five meet timing, with the
post-route netlist and SDF written (`P1`). The power testbench is copied into the run folder with its clock set to
7.0 ns, the netlist is simulated in xsim with SDF delays for 4000 random cycles, and the resulting `act.saif` is read
before `report_power` in a second run (`P2`). Drivers: `scripts/saif_run.ps1` (Windows) or `scripts/saif_xsim.sh`
(Linux). The `P2` reports give confidence High with 50–53% of design nets matched; the simulation logs contain no
timing-violation messages. A sixth `P1` row is the hybrid at 5.0 ns.

## 7. BNN processing element

`rtl/bnn_pe.v` computes SIMD XNOR bits per cycle, the popcount of `popcount_core`, an accumulation over input
chunks and a comparison with a threshold into which batch normalisation is folded (`flip` reverses it for negative
scale factors). Inputs not divisible by SIMD are padded with activation 0 and weight 1. `popcount_core.v` selects the
style:

```
python gen/gen_popcount.py 64 --outdir rtl --alias popcount_core --alias-style hybrid
```

The included `rtl/popcount_core.v` selects `pc_beh_64`, the last style simulated.

## 8. Analysis scripts

| Script | Output |
|---|---|
| `analysis/reproduce_tables.py` | Tables 4–11 of the article and consistency checks (`results/tables.md`) |
| `analysis/make_figures.py` | Figs. 5 and 6 (`figures/`) |
| `analysis/collect2.py` | median [min–max] tables, win/tie verdicts (`E1`, `E2`, `E3`), period calibration; `--watts` for power in W |
| `analysis/collect.py` | quick median tables and a three-panel overview plot of one experiment |
| `analysis/make_xlsx.py` | `results/results_all.xlsx`, the CSV as a workbook with one sheet per experiment |

Significance rule for speed: style A is faster than style B only if A's slowest run beats B's fastest run;
otherwise the result is a tie.
