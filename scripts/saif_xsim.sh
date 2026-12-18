#!/usr/bin/env bash
# saif_xsim.sh : Linux equivalent of saif_run.ps1 (experiment E4). SAIF-based power for one design.
# usage (from the package root): ./scripts/saif_xsim.sh <style> <N> <period_ns> [strategy]
#   e.g. ./scripts/saif_xsim.sh hybrid 64 7.0
# Use a period at which every style meets timing (7.0 ns at N = 64 in the article).
# Steps: P1 run with post-route netlist + SDF -> testbench copy with the clock set to the period ->
#        post-route timing simulation in xsim -> act.saif -> P2 run whose report_power reads act.saif.
# environment: XILINX_VIVADO (Vivado install folder; set by Vivado's settings64.sh)
set -euo pipefail
S=${1:?style}; N=${2:?N}; T=${3:?period_ns}; ST=${4:-S1}
: "${XILINX_VIVADO:?source <Vivado>/settings64.sh first}"
TOP=top_${S}_${N}; TB=tb_power_$TOP; ROOT=$PWD
D1=$ROOT/results/runs/P1_${S}_${N}_L-_rebuilt_T${T}_${ST}
D2=$ROOT/results/runs/P2_${S}_${N}_L-_rebuilt_T${T}_${ST}
CSV=$ROOT/results/results_all.csv

if [[ ! -f $D1/post_route.sdf ]]; then
  echo "[1/4] implementing $TOP at $T ns"
  vivado -mode batch -nojournal -nolog -source scripts/one2.tcl -tclargs P1 $S $N $T $ST rtl rebuilt - 1 >/dev/null
fi
[[ -f $D1/post_route.sdf ]] || { echo "post_route.sdf not written in $D1"; exit 1; }
WNS=$(grep "^P1,$S,$N,-,rebuilt,$T,$ST," "$CSV" | tail -1 | cut -d, -f12)
awk -v w="$WNS" 'BEGIN{exit !(w < 0)}' && echo "WARNING: WNS = $WNS ns at $T ns; the timing simulation is not valid. Use a larger period."

echo "[2/4] testbench clock set to $T ns"
HALF=$(awk -v t="$T" 'BEGIN{print t/2}')
sed -E "s|always #[0-9.]+ clk = ~clk;.*|always #$HALF clk = ~clk;   // clock period $T ns|" tb/$TB.v > $D1/$TB.v
printf 'open_saif act.saif\nlog_saif [get_objects -r /%s/dut/*]\nrun all\nclose_saif\nquit\n' "$TB" > $D1/saif.tcl

echo "[3/4] post-route timing simulation (log: $D1/sim.log)"
( cd "$D1"
  sed -i -E 's/\$sdf_annotate\("[^"]*post_route\.sdf"/$sdf_annotate("post_route.sdf"/' post_route.v
  SRC="post_route.v $TB.v"
  grep -qE '^\s*module\s+glbl\b' post_route.v || SRC="$SRC $XILINX_VIVADO/data/verilog/src/glbl.v"
  { xvlog $SRC
    xelab -debug typical -L simprims_ver -transport_int_delays -pulse_r 0 -pulse_int_r 0 $TB glbl -s sim_$TOP -timescale 1ns/1ps
    xsim sim_$TOP -tclbatch saif.tcl; } > sim.log 2>&1 )
[[ -f $D1/act.saif ]] || { echo "act.saif not created, see $D1/sim.log"; exit 1; }
V=$(grep -ciE 'timing violation|\$setup|\$hold' $D1/sim.log || true)
[[ $V == 0 ]] || echo "WARNING: $V timing-violation messages in sim.log"

echo "[4/4] power with act.saif"
mkdir -p "$D2"; cp "$D1/act.saif" "$D2/act.saif"
grep -v "^P2,$S,$N,-,rebuilt,$T,$ST," "$CSV" > "$CSV.tmp" && mv "$CSV.tmp" "$CSV"
vivado -mode batch -nojournal -nolog -source scripts/one2.tcl -tclargs P2 $S $N $T $ST rtl rebuilt - 0 >/dev/null
grep "^P2,$S,$N," "$CSV" | tail -1
grep -E "^\| (Dynamic|Confidence Level|Design Nets Matched)" "$D2/power.rpt" || true
