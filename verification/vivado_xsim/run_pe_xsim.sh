#!/usr/bin/env bash
# run_pe_xsim.sh : PE verification in Vivado xsim with the hybrid and the beh popcount (Section 4.2).
# usage (from the package root, after sourcing <Vivado>/settings64.sh): ./verification/vivado_xsim/run_pe_xsim.sh
# Rebuilds the xsim databases in build/xsim_pe/ and writes bnn_pe_<style>_xsim.log next to this script.
set -euo pipefail
PY=${PYTHON:-python3}; ROOT=$PWD; OUT=$ROOT/verification/vivado_xsim
for s in hybrid beh; do
  B=$ROOT/build/xsim_pe/$s; mkdir -p $B
  $PY gen/gen_popcount.py 64 --outdir $B --alias popcount_core --alias-style $s >/dev/null
  ( cd $B
    xvlog $ROOT/rtl/cells.v pc_${s}_64.v popcount_core.v $ROOT/rtl/bnn_pe.v $ROOT/tb/tb_bnn_pe.v > xvlog.out
    xelab tb_bnn_pe -s pe_sim_$s -timescale 1ns/1ps > xelab.out
    xsim pe_sim_$s -runall -log $OUT/bnn_pe_${s}_xsim.log > /dev/null )
  grep -h "PASS\|FAIL" $OUT/bnn_pe_${s}_xsim.log
done
