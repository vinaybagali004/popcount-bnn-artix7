# Exact popcount engines for BNN accelerators on Artix-7: generator, RTL, scripts and raw results

DOI: [10.5281/zenodo.25373242](https://doi.org/10.5281/zenodo.25373242)

Data and code for the article

> V.R. Bagali, A. Gudnavar, *Exact hybrid carry-save and 4:2 compressor popcount engines for binary neural
> network accelerators on FPGAs: an evaluation against tool-inferred adder trees*, manuscript submitted to
> Manuscript under review (2026).

The package contains everything needed to regenerate the five popcount styles, re-run every implementation, and
rebuild Tables 4–11 and Figs. 5–6 of the article from the raw Vivado reports:

| Style    | Description                                                                 |
|----------|-----------------------------------------------------------------------------|
| `beh`    | behavioural `for`-loop sum; structure chosen by the synthesis tool          |
| `rca`    | balanced tree of ripple-carry adders built from full-adder cells             |
| `csa`    | Wallace-style 3:2 reduction, then one carry-propagate adder                 |
| `c42`    | 4:2 compressors only, then one carry-propagate adder                        |
| `hybrid` | L layers of 4:2 compressors (default L = 2), 3:2 tree, one carry-propagate adder |

Device: AMD Artix-7 `xc7a100tcsg324-1`. Tool: Vivado 2024.2 (win64). Widths: N = 16, 32, 64, 128, 256.

## Contents

```
gen/gen_popcount.py        generator: pc_<style>_<N>.v, top_<style>_<N>.v (registered wrapper), testbenches
rtl/                       cell library (cells.v), generated popcounts and wrappers for N = 16-256, BNN PE (bnn_pe.v)
rtl_L0 ... rtl_L3/         hybrid popcounts with L = 0-3 layers of 4:2 compressors (experiment E3)
tb/                        self-checking popcount testbenches, power-stimulus testbenches, PE testbench
tb_L0 ... tb_L3/           self-checking testbenches for the layer sweep
scripts/                   Vivado flow: one2.tcl (one run), periods.csv (target clock per N),
                           sweep.ps1 / run_all.sh (an experiment, Windows / Linux),
                           saif_run.ps1 / saif_xsim.sh (SAIF power, Windows / Linux), one.tcl (quick S1 run)
analysis/                  reproduce_tables.py (Tables 4-11), make_figures.py (Figs. 5-6),
                           collect2.py (median/range tables, win/tie verdicts, period calibration),
                           collect.py (quick overview), make_xlsx.py (CSV -> workbook)
results/results_all.csv    one row per implementation run (235 rows); results_all.xlsx is the same data
results/results_pilot.csv  S1 pilot at the final clock periods, and the determinism repeat (E0)
results/runs/<run>/        util.rpt, timing.rpt, power.rpt and clk.xdc of every run (236 runs);
                           the SAIF runs also hold post_route.v/.sdf, the testbench, act.saif and simulation logs
results/tables.md          output of reproduce_tables.py
figures/                   output of make_figures.py
verification/              run_icarus.sh and its logs (icarus/); PE check in Vivado xsim (vivado_xsim/)
docs/METHODS.md            procedural details: generation, flow, fairness rules, clock periods, power, PE
future/                    train_export.py: BNN training and weight export for future work (not run)
SHA256SUMS                 checksums of every file
```

## Experiments and run names

| CSV `exp` | Article | What varies | Strategies | Runs |
|-----------|---------|-------------|-----------|------|
| `E1` | E1 | style × N, `flatten_hierarchy = rebuilt` | S1–S5 | 125 |
| `E2` | E2 | as E1 with `flatten_hierarchy = none` | S1–S3 | 75 |
| `E3` | E3 | hybrid with L = 0–3, N = 64 and 256 | S1–S3 | 24 |
| `P1` | E4 | N = 64 at T = 7.0 ns, vectorless power, post-route netlist written (plus the hybrid at 5.0 ns) | S1 | 6 |
| `P2` | E4 | the same five designs with SAIF activity from post-route timing simulation | S1 | 5 |
| `E0` | Sec. 4.3 | repeat of hybrid, N = 16, S1 (determinism check; in `results_pilot.csv`) | S1 | 1 |

Run folders are named `<exp>_<style>_<N>_L<L>_<flatten>_T<period>_<strategy>`, e.g.
`E1_hybrid_64_L-_rebuilt_T5.0_S1`.

Strategies (placer / router directive): S1 Default/Default, S2 Explore/Explore, S3 AltSpreadLogic_high/Default,
S4 ExtraTimingOpt/MoreGlobalIterations, S5 WLDrivenBlockPlacement/AggressiveExplore.

## Columns of `results_all.csv`

| Column | Meaning |
|--------|---------|
| `exp` | experiment label (table above) |
| `style` | popcount style |
| `N` | number of one-bit inputs |
| `L` | number of 4:2 layers (E3 only; `-` otherwise) |
| `flatten` | `synth_design -flatten_hierarchy` setting |
| `period_ns` | target clock period T (ns) |
| `strategy` | S1–S5 |
| `LUT`, `FF`, `CARRY4` | number of LUT*, FD* and CARRY4 cells in the routed netlist |
| `logic_levels` | `LOGIC_LEVELS` of the worst setup path (LUT and CARRY4 cells) |
| `WNS_ns` | worst negative slack (ns) |
| `Fmax_MHz` | 1000 / (T − WNS) |
| `dyn_power_W` | dynamic power from `report_power` (W); vectorless except for `P2` (SAIF) |

## Reproducing the tables and figures

```
python analysis/reproduce_tables.py            # standard library only; prints Tables 4-11, checks
python analysis/make_figures.py                # needs pandas and matplotlib; writes figures/
python analysis/collect2.py E1                 # median [min-max] tables and win/tie verdicts
python analysis/make_xlsx.py                   # needs openpyxl; rewrites results/results_all.xlsx
```

`reproduce_tables.py` reads `results_all.csv` and, for Tables 7 and 11, the `util.rpt`, `timing.rpt` and
`power.rpt` files of the individual runs.

## Re-running the experiments

Requirements: Python 3 and Vivado 2024.2 (other versions may give different numbers). Windows drivers are
PowerShell scripts; the Linux drivers do the same steps. Run from the package root. See `docs/METHODS.md` for details.

```
# 1. generate RTL and testbenches (already included; the generator reproduces them byte for byte)
python gen/gen_popcount.py 64 --outdir rtl --tbdir tb                 # one width, L = 2
python gen/gen_popcount.py 64 --layers 0 --outdir rtl_L0 --tbdir tb_L0

# 2. functional verification (Icarus Verilog): every check, logs in verification/icarus/
./verification/run_icarus.sh

# 3. implementation sweeps (each run appends one row to results/results_all.csv and writes results/runs/<run>/)
.\scripts\sweep.ps1 -Exp E1 -Strategies S1,S2,S3,S4,S5        # Windows
./scripts/run_all.sh E1 "S1 S2 S3 S4 S5"                     # Linux (likewise E2 "S1 S2 S3", E3 "S1 S2 S3")
vivado -mode batch -source scripts/one2.tcl -tclargs E1 hybrid 64 5.0 S1 rtl rebuilt - 0     # one run

# 4. SAIF power at N = 64 (experiment E4), once per style
.\scripts\saif_run.ps1 -Style hybrid -N 64 -Period 7.0         # Windows
./scripts/saif_xsim.sh hybrid 64 7.0                         # Linux, after sourcing <Vivado>/settings64.sh
```

`sweep.ps1` and `run_all.sh` skip rows already in `results_all.csv`; move the file away to start again. Pass `-Vivado <path>`
(sweep.ps1) or `-VivadoBin <folder>` (saif_run.ps1) if Vivado is not in `C:\Xilinx\Vivado\2024.2\bin`; on Linux set
`VIVADO=<path to vivado>` for `run_all.sh`.

BNN processing element: `rtl/popcount_core.v` selects the popcount used by `bnn_pe.v`. Regenerate it for the
style to test, then simulate:

```
python gen/gen_popcount.py 64 --outdir rtl --alias popcount_core --alias-style hybrid
iverilog -g2012 -o pe rtl/cells.v rtl/pc_hybrid_64.v rtl/popcount_core.v rtl/bnn_pe.v tb/tb_bnn_pe.v && vvp pe
```

## Verification included

| Check | Result | Log |
|-------|--------|-----|
| All five styles, N = 16, exhaustive (65,536 vectors + corner cases) | PASS | `verification/icarus/popcount_N16.log` |
| All five styles, N = 32, 64, 100, 128, 256 (corner cases + 50,000 random) | PASS | `popcount_N*.log` |
| Layer sweep L = 0–3 at N = 64 and 256 | PASS | `popcount_L*_N*.log` |
| BNN PE with hybrid and beh popcount, 300 random 200-input neurons | PASS | `bnn_pe_*.log`, `vivado_xsim/` |

The PE check in Vivado xsim can be repeated with `verification/vivado_xsim/run_pe_xsim.sh` (or `.ps1`). Compiled
simulator databases and executables are not included: they are specific to one Vivado build and operating system,
and these scripts rebuild them.

N = 100 is not part of the implementation study; its files are produced by `python gen/gen_popcount.py 100`.

## Notes

- LUT, FF and CARRY4 counts are identical under all strategies for every design; a repeat of the hybrid at
  N = 16 under S1 (`E0`) reproduced every metric of the corresponding E1 run.
- Power values from `report_power` are at the tool's 1 mW resolution for vectorless runs.
- The host name in the report and log headers has been replaced by `<host>`, and Windows line endings have been
  converted to Unix ones. No other change was made to any report.
- The report files are Vivado output and keep their AMD/Xilinx header lines.
- The Linux drivers (`run_all.sh`, `saif_xsim.sh`, `run_pe_xsim.sh`) and `one.tcl` were checked against stand-in
  tools for the commands and arguments they issue; the article's runs used the Windows drivers.
- `rtl_L*/` holds only the hybrid files, since E3 implements only the hybrid; the generator also writes the
  other styles, which do not depend on L.

## Licence

Code (`gen/`, `rtl*/`, `tb*/`, `scripts/`, `analysis/`, `future/`, the scripts in `verification/`): MIT licence. Data and documentation (`results/`, `figures/`, `docs/`, the logs in `verification/`): Creative Commons Attribution 4.0 International (CC BY 4.0). See `LICENSE`.

## Citation

Please cite the article above and this dataset (see `CITATION.cff`):

> V.R. Bagali, A. Gudnavar, Exact popcount engines for BNN accelerators on Artix-7: generator, RTL, scripts and
> raw results, version 1.0.0, Zenodo, 2026. https://doi.org/10.5281/zenodo.25373242

Contact: Vinayakumar R. Bagali, vinaybagali004@gmail.com
