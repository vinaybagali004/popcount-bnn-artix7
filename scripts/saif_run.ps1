# saif_run.ps1 : SAIF-based power for ONE design, all steps in one go (Windows PowerShell).
# Put this file in C:\work\kit\scripts\ and run from C:\work\kit, e.g.
#   .\scripts\saif_run.ps1 -Style hybrid -N 64 -Period 7.0
# Choose -Period so EVERY style at that N meets timing (same value for all 5 styles at one N).
#
# What it does:
#   1. P1 run: synth + implement at -Period, write post-route netlist + SDF   (skipped if already there)
#   2. copies the power testbench into the run folder and sets its clock to -Period
#      (the original tb\ files are not touched, so sweep.ps1 cannot undo this)
#   3. post-route timing simulation in xsim -> act.saif
#   4. P2 run: same design and clock again, report_power now reads act.saif
#   Result: a row with exp = P2 in results\results_all.csv  (dyn_power_W = SAIF-based power)
param(
  [Parameter(Mandatory=$true)][ValidateSet("beh","rca","csa","c42","hybrid")][string]$Style,
  [Parameter(Mandatory=$true)][int]$N,
  [Parameter(Mandatory=$true)][string]$Period,
  [string]$Strategy = "S1",
  [string]$VivadoBin = "C:\Xilinx\Vivado\2024.2\bin",
  [switch]$Resim          # force the timing simulation to run again even if act.saif exists
)
$ErrorActionPreference = "Continue"   # Vivado tools print to stderr; errors are checked explicitly below
$kit    = (Get-Location).Path
$vivado = Join-Path $VivadoBin "vivado.bat"
foreach ($t in "vivado.bat","xvlog.bat","xelab.bat","xsim.bat") {
  if (!(Test-Path (Join-Path $VivadoBin $t))) { throw "$t not found in $VivadoBin. Pass -VivadoBin with your Vivado bin folder." }
}
$glbl = Join-Path (Split-Path $VivadoBin -Parent) "data\verilog\src\glbl.v"
if (!(Test-Path $glbl)) { throw "glbl.v not found at $glbl" }

$top  = "top_${Style}_${N}"
$tb   = "tb_power_$top"
$tag1 = "P1_${Style}_${N}_L-_rebuilt_T${Period}_${Strategy}"
$tag2 = "P2_${Style}_${N}_L-_rebuilt_T${Period}_${Strategy}"
$d1   = Join-Path $kit "results\runs\$tag1"
$d2   = Join-Path $kit "results\runs\$tag2"

# ---- 1. implementation + post-route netlist ----
if (!(Test-Path "$d1\post_route.sdf")) {
  Write-Host "[1/4] Implementing $top at $Period ns (writes post-route netlist)..."
  & $vivado -mode batch -nojournal -nolog -source scripts/one2.tcl -tclargs P1 $Style $N $Period $Strategy rtl rebuilt - 1 | Out-Null
  if (!(Test-Path "$d1\post_route.sdf")) { throw "post_route.sdf was not written in $d1 . Run one2.tcl by hand to see the error." }
} else { Write-Host "[1/4] Post-route netlist already exists, skipping implementation." }
$wnsLine = (Get-Content (Join-Path $kit "results\results_all.csv") | Select-String "^P1,$Style,$N,-,rebuilt,$Period,$Strategy," | Select-Object -Last 1)
if ($wnsLine) {
  $wns = [double]($wnsLine.Line.Split(",")[11])
  if ($wns -lt 0) { Write-Warning "WNS = $wns ns at $Period ns: this design FAILS timing, so the timing simulation will be wrong. Use a larger -Period." }
}

if ((Test-Path "$d1\act.saif") -and -not $Resim) {
  Write-Host "[2-3/4] act.saif already exists, skipping simulation (use -Resim to redo it)."
} else {
# ---- 2. testbench copy with the right clock ----
$half = [string]([double]$Period / 2)
$tbSrc = Join-Path $kit "tb\$tb.v"
if (!(Test-Path $tbSrc)) { throw "$tbSrc not found" }
$tbDst = Join-Path $d1 "$tb.v"
(Get-Content $tbSrc) -replace 'always #[0-9.]+ clk', "always #$half clk" | Set-Content -Encoding ascii $tbDst
Write-Host "[2/4] Testbench clock set to $Period ns (half period #$half)."

# ---- 3. timing simulation -> act.saif ----
@"
open_saif act.saif
log_saif [get_objects -r /$tb/dut/*]
run all
close_saif
quit
"@ | Set-Content -Encoding ascii (Join-Path $d1 "saif.tcl")

Push-Location $d1
try {
  Write-Host "[3/4] Timing simulation in xsim (log: $d1\sim.log)..."
  $glblFwd = $glbl -replace '\\','/'
  if (Test-Path sim.log) { Remove-Item sim.log }
  # make the netlist's $sdf_annotate point to the SDF in this folder (Vivado may have written a longer relative path)
  $nl = Get-Content post_route.v
  $nl -replace '\$sdf_annotate\("[^"]*post_route\.sdf"', '$$sdf_annotate("post_route.sdf"' | Set-Content -Encoding ascii post_route.v
  # the timesim netlist usually already contains a glbl module; compiling glbl.v again would clash
  $srcs = @("post_route.v", "$tb.v")
  if (!(Select-String -Path post_route.v -Pattern '^\s*module\s+glbl\b' -Quiet)) { $srcs += $glblFwd }
  function Check($step) {
    if (Select-String -Path sim.log -Pattern 'was blocked by|Device Guard' -Quiet) {
      throw "$step was BLOCKED by Windows (Smart App Control / Device Guard). Turn Smart App Control off, then rerun."
    }
    if ($LASTEXITCODE -ne 0 -or (Select-String -Path sim.log -Pattern '^ERROR:' -Quiet)) { throw "$step failed, see $d1\sim.log" }
  }
  & (Join-Path $VivadoBin "xvlog.bat") $srcs *>> sim.log
  Check "xvlog"
  # SDF: the netlist from write_verilog -sdf_anno true already calls $sdf_annotate("post_route.sdf").
  # (We do not pass -sdfmax: Windows .bat files split the "=" in "/tb/dut=file.sdf" into two arguments.)
  if (!(Select-String -Path post_route.v -Pattern 'sdf_annotate' -Quiet)) {
    throw "post_route.v has no `$sdf_annotate line; rebuild it with one2.tcl (TIMESIM = 1)."
  }
  & (Join-Path $VivadoBin "xelab.bat") -debug typical -L simprims_ver -transport_int_delays -pulse_r 0 -pulse_int_r 0 $tb glbl -s "sim_$top" -timescale 1ns/1ps *>> sim.log
  Check "xelab"
  & (Join-Path $VivadoBin "xsim.bat") "sim_$top" -tclbatch saif.tcl *>> sim.log
  Check "xsim"
} finally { Pop-Location }
if (!(Test-Path "$d1\act.saif")) { throw "act.saif was not created, see $d1\sim.log" }
$viol = (Select-String -Path "$d1\sim.log" -Pattern 'Timing violation|\$setup|\$hold' | Measure-Object).Count
if ($viol -gt 0) { Write-Warning "$viol timing-violation messages in sim.log: the clock is too fast for this design." }

}

# ---- 4. power with the SAIF ----
New-Item -ItemType Directory -Force $d2 | Out-Null
Copy-Item "$d1\act.saif" "$d2\act.saif" -Force
$csvPath = Join-Path $kit "results\results_all.csv"
(Get-Content $csvPath) | Where-Object { $_ -notmatch "^P2,$Style,$N,-,rebuilt,$Period,$Strategy," } | Set-Content -Encoding ascii $csvPath
Write-Host "[4/4] Power run with act.saif..."
& $vivado -mode batch -nojournal -nolog -source scripts/one2.tcl -tclargs P2 $Style $N $Period $Strategy rtl rebuilt - 0 | Out-Null

$rpt = Join-Path $d2 "power.rpt"
$row  = (Get-Content (Join-Path $kit "results\results_all.csv") | Select-String "^P2,$Style,$N," | Select-Object -Last 1).Line
$pw = $row.Split(",")[13]
Write-Host ""
Write-Host "Done: $top at $Period ns"
Write-Host "  CSV row : $row"
if ($pw -ne "NA") { Write-Host ("  Dynamic power: {0:N3} mW" -f ([double]$pw * 1000)) }
Write-Host "  Confidence (from power.rpt):"
Select-String -Path $rpt -Pattern "^\| (Design implementation state|Clock nodes activity|I/O nodes activity|Internal nodes activity|Device models|Overall confidence)" | ForEach-Object { Write-Host "   $($_.Line)" }
if (Select-String -Path $rpt -Pattern "Dynamic \(W\)" -Quiet) { Write-Warning "power.rpt is still in W (3 decimals). Apply the one2.tcl edit for mW units." }
Write-Host "  Report  : $rpt"
