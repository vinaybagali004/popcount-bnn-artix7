#!/usr/bin/env bash
# run_all.sh : Linux equivalent of sweep.ps1. Runs one experiment; rows already in results/results_all.csv are skipped.
# usage (from the package root):
#   ./scripts/run_all.sh E1 "S1 S2 S3 S4 S5"      # 125 runs
#   ./scripts/run_all.sh E2 "S1 S2 S3"            # hierarchy kept, 75 runs
#   ./scripts/run_all.sh E3 "S1 S2 S3"            # hybrid, L = 0-3, N = 64 and 256, 24 runs
# environment: VIVADO (default: vivado on PATH), PYTHON (default: python3), SIZES (e.g. "16 64")
set -euo pipefail
EXP=${1:?experiment E1, E2 or E3}; STRATS=${2:-S1}
VIVADO=${VIVADO:-vivado}; PYTHON=${PYTHON:-python3}
CSV=results/results_all.csv; mkdir -p results
declare -A PER
while IFS=, read -r n t; do [[ $n == N ]] || PER[$n]=$t; done < scripts/periods.csv
if [[ $EXP == E3 ]]; then NS=${SIZES:-"64 256"}; else NS=${SIZES:-"16 32 64 128 256"}; fi
for n in $NS; do
  if [[ $EXP == E3 ]]; then for L in 0 1 2 3; do $PYTHON gen/gen_popcount.py $n --layers $L --outdir rtl_L$L --tbdir tb_L$L >/dev/null; done
  else $PYTHON gen/gen_popcount.py $n --outdir rtl --tbdir tb >/dev/null; fi
done
done_row() { [[ -f $CSV ]] && grep -q "^$1,$2,$3,$4,$5,$6,$7," "$CSV"; }
run() {  # exp style N L flatten T strategy rtldir
  if done_row "$1" "$2" "$3" "$4" "$5" "$6" "$7"; then echo "skip (done): $*"; return; fi
  echo "run: $*"
  "$VIVADO" -mode batch -nojournal -nolog -source scripts/one2.tcl -tclargs "$1" "$2" "$3" "$6" "$7" "$8" "$5" "$4" 0 >/dev/null
}
for n in $NS; do T=${PER[$n]}
  for s in $STRATS; do
    if [[ $EXP == E3 ]]; then for L in 0 1 2 3; do run E3 hybrid $n $L rebuilt $T $s rtl_L$L; done
    else F=$([[ $EXP == E2 ]] && echo none || echo rebuilt)
      for st in beh rca csa c42 hybrid; do run $EXP $st $n - $F $T $s rtl; done; fi
  done
done
echo "finished: $CSV"
