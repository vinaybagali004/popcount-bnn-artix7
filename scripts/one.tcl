# one.tcl : quick single run, kept for compatibility with earlier versions of the kit.
# usage: vivado -mode batch -source scripts/one.tcl -tclargs <style> <N> [period_ns]
# It runs the same flow as one2.tcl (part xc7a100tcsg324-1, strategy S1, hierarchy rebuilt) and appends
# a row labelled "Q" to results/results_all.csv; reports go to results/runs/Q_<style>_<N>_L-_rebuilt_T<period>_S1/.
set style  [lindex $argv 0]
set N      [lindex $argv 1]
set period [expr {[llength $argv] > 2 ? [lindex $argv 2] : 4.0}]
set argv   [list Q $style $N $period S1 rtl rebuilt - 0]
set argc   [llength $argv]
source [file join [file dirname [info script]] one2.tcl]
