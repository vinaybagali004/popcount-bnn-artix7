#!/usr/bin/env bash
# run_icarus.sh : re-runs every functional check of verification/icarus/ with Icarus Verilog (iverilog, vvp).
# usage (from the package root): ./verification/run_icarus.sh            # about 15 min; N = 256 cases are the slowest
# Generated files go to build/; logs are rewritten in verification/icarus/.
set -euo pipefail
PY=${PYTHON:-python3}; B=build/icarus; L=verification/icarus; mkdir -p $B $L
run() { local name=$1; shift; iverilog -g2012 -o $B/$name "$@"; vvp -n $B/$name > $L/$name.log; grep -hE "PASS|FAIL" $L/$name.log; }
for n in 16 32 64 128 256; do run popcount_N$n rtl/cells.v rtl/pc_*_$n.v tb/tb_popcount_$n.v; done
$PY gen/gen_popcount.py 100 --outdir $B/rtl100 --tbdir $B/tb100 >/dev/null
run popcount_N100 rtl/cells.v $B/rtl100/pc_*_100.v $B/tb100/tb_popcount_100.v
for Lr in 0 1 2 3; do for n in 64 256; do
  $PY gen/gen_popcount.py $n --layers $Lr --outdir $B/rtl_L$Lr --tbdir $B/tb_L$Lr >/dev/null
  run popcount_L${Lr}_N$n rtl/cells.v $B/rtl_L$Lr/pc_*_$n.v $B/tb_L$Lr/tb_popcount_$n.v
done; done
for s in hybrid beh; do
  $PY gen/gen_popcount.py 64 --outdir $B/pe_$s --alias popcount_core --alias-style $s >/dev/null
  run bnn_pe_$s rtl/cells.v $B/pe_$s/pc_${s}_64.v $B/pe_$s/popcount_core.v rtl/bnn_pe.v tb/tb_bnn_pe.v
done
