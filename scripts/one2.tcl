# one2.tcl : one design, one strategy -> one row appended to results/results_all.csv
# usage: vivado -mode batch -source scripts/one2.tcl -tclargs EXP STYLE N PERIOD STRATEGY [RTLDIR] [FLATTEN] [L] [TIMESIM]
#   EXP       E1 | E2 | E3 (label only, goes into the CSV)
#   STRATEGY  S1..S5 (see table below)
#   RTLDIR    folder with pc_<style>_<N>.v and top_<style>_<N>.v   (default rtl)
#   FLATTEN   rebuilt (Vivado default) | none (hierarchy kept, for E2)
#   L         number of 4:2 layers, only a label for the CSV (E3)
#   TIMESIM   1 = also write post-route netlist + SDF (needed only for the SAIF step)
lassign $argv exp style N period strat
set rtldir   [expr {[llength $argv] > 5 ? [lindex $argv 5] : "rtl"}]
set flatten  [expr {[llength $argv] > 6 ? [lindex $argv 6] : "rebuilt"}]
set Ltag     [expr {[llength $argv] > 7 ? [lindex $argv 7] : "-"}]
set timesim  [expr {[llength $argv] > 8 ? [lindex $argv 8] : 0}]

# strategy table: placer directive, router directive (names valid for Vivado 2024.x; if one is rejected, edit here)
array set PD {S1 Default S2 Explore S3 AltSpreadLogic_high S4 ExtraTimingOpt S5 WLDrivenBlockPlacement}
array set RD {S1 Default S2 Explore S3 Default              S4 MoreGlobalIterations S5 AggressiveExplore}

set part xc7a100tcsg324-1          ;# change to your board's part
set top  top_${style}_${N}
set tag  ${exp}_${style}_${N}_L${Ltag}_${flatten}_T${period}_${strat}
set out  results/runs/$tag; file mkdir $out

read_verilog rtl/cells.v
read_verilog $rtldir/pc_${style}_${N}.v
read_verilog $rtldir/${top}.v
set fx [open $out/clk.xdc w]; puts $fx "create_clock -period $period \[get_ports clk\]"; close $fx
read_xdc $out/clk.xdc

synth_design -top $top -part $part -mode out_of_context -flatten_hierarchy $flatten
opt_design
place_design -directive $PD($strat)
route_design -directive $RD($strat)

set lut [llength [get_cells -hier -filter {REF_NAME =~ LUT*}]]
set ff  [llength [get_cells -hier -filter {REF_NAME =~ FD*}]]
set cy  [llength [get_cells -hier -filter {REF_NAME == CARRY4}]]
set tp  [get_timing_paths -setup -max_paths 1]
set wns [get_property SLACK $tp]
set lv  "NA"; catch {set lv [get_property LOGIC_LEVELS $tp]}
set fmax [expr {1000.0 / ($period - $wns)}]
report_utilization    -file $out/util.rpt
report_timing_summary -file $out/timing.rpt
if {[file exists $out/act.saif]} { read_saif $out/act.saif }
catch {set_units -power mW}
report_power -file $out/power.rpt
set dyn "NA"
set fp [open $out/power.rpt]; set txt [read $fp]; close $fp
regexp {Dynamic \(([um]?W)\)\s*\|\s*([0-9.]+)} $txt -> unit dyn
if {$dyn ne "NA" && $unit eq "mW"} { set dyn [format %.6f [expr {$dyn/1000.0}]] }
if {$dyn ne "NA" && $unit eq "uW"} { set dyn [format %.9f [expr {$dyn/1.0e6}]] }

set csv results/results_all.csv
if {![file exists $csv]} {
  set f [open $csv w]
  puts $f "exp,style,N,L,flatten,period_ns,strategy,LUT,FF,CARRY4,logic_levels,WNS_ns,Fmax_MHz,dyn_power_W"
  close $f
}
set f [open $csv a]
puts $f "$exp,$style,$N,$Ltag,$flatten,$period,$strat,$lut,$ff,$cy,$lv,$wns,[format %.1f $fmax],$dyn"
close $f

# the post-route netlist is only needed for the SAIF power step; failure here must not lose the result row
if {$timesim} {
  if {[catch {
    write_verilog -mode timesim -sdf_anno true -force $out/post_route.v
    write_sdf -force $out/post_route.sdf
  } err]} { puts "WARNING: timesim netlist not written: $err" }
}
