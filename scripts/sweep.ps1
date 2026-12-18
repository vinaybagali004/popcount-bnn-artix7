# sweep.ps1 : runs a whole experiment on Windows PowerShell and skips rows that already exist (safe to restart).
# Examples (run from the kit folder, e.g. C:\work\kit):
#   .\scripts\sweep.ps1 -Exp E1 -Strategies S1                 # pilot: one strategy, find the clock periods
#   .\scripts\sweep.ps1 -Exp E1 -Strategies S1,S2,S3,S4,S5     # full E1
#   .\scripts\sweep.ps1 -Exp E2 -Strategies S1,S2,S3           # hierarchy kept
#   .\scripts\sweep.ps1 -Exp E3 -Strategies S1,S2,S3           # layer sweep for hybrid, L = 0..3, N = 64 and 256
param(
  [Parameter(Mandatory=$true)][ValidateSet("E1","E2","E3")][string]$Exp,
  [string[]]$Strategies = @("S1"),
  [string]$Vivado = "C:\Xilinx\Vivado\2024.2\bin\vivado.bat",
  [string]$Sizes = "",
  [string]$PeriodFile = "scripts\periods.csv"
)
$ErrorActionPreference = "Stop"
$styles = @("beh","rca","csa","c42","hybrid")
# clock period per N (ns): the SAME for all styles at a given N. Edit scripts\periods.csv after the pilot.
$per = @{}
foreach ($l in Get-Content $PeriodFile | Select-Object -Skip 1) { $a = $l.Split(","); $per[$a[0]] = $a[1] }

if ($Exp -eq "E3") { $Ns = @(64,256) } else { $Ns = @(16,32,64,128,256) }
if ($Sizes -ne "") { $Ns = $Sizes.Split(",") | ForEach-Object { [int]$_ } }

# generate RTL once
foreach ($n in $Ns) {
  if ($Exp -eq "E3") { 0..3 | ForEach-Object { python gen\gen_popcount.py $n --layers $_ --outdir "rtl_L$_" --tbdir "tb_L$_" | Out-Null } }
  else { python gen\gen_popcount.py $n --outdir rtl --tbdir tb | Out-Null }
}
New-Item -ItemType Directory -Force results | Out-Null
$csv = "results\results_all.csv"

function Done($exp,$style,$n,$L,$flat,$T,$s) {
  if (!(Test-Path $csv)) { return $false }
  $pat = "^$exp,$style,$n,$L,$flat,$T,$s,"
  return [bool](Select-String -Path $csv -Pattern $pat -Quiet)
}

$jobs = @()
foreach ($n in $Ns) {
  $T = $per["$n"]
  foreach ($s in $Strategies) {
    if ($Exp -eq "E3") {
      foreach ($L in 0..3) { $jobs += ,@("E3","hybrid",$n,$T,$s,"rtl_L$L","rebuilt","$L") }
    } else {
      $flat = $(if ($Exp -eq "E2") { "none" } else { "rebuilt" })
      foreach ($st in $styles) { $jobs += ,@($Exp,$st,$n,$T,$s,"rtl",$flat,"-") }
    }
  }
}
$i = 0
foreach ($j in $jobs) {
  $i++
  if (Done $j[0] $j[1] $j[2] $j[7] $j[6] $j[3] $j[4]) { Write-Host "[$i/$($jobs.Count)] skip (done): $($j -join ' ')"; continue }
  Write-Host "[$i/$($jobs.Count)] $($j -join ' ')"
  & $Vivado -mode batch -nojournal -nolog -source scripts/one2.tcl -tclargs $j[0] $j[1] $j[2] $j[3] $j[4] $j[5] $j[6] $j[7] 0 | Out-Null
}
Write-Host "Finished. Results: $csv"
