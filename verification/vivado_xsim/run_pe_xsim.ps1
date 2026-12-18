# run_pe_xsim.ps1 : PE verification in Vivado xsim with the hybrid and the beh popcount (Windows PowerShell).
# usage (from the package root): .\verification\vivado_xsim\run_pe_xsim.ps1 [-VivadoBin C:\Xilinx\Vivado\2024.2\bin]
# Rebuilds the xsim databases in build\xsim_pe\ and writes bnn_pe_<style>_xsim.log next to this script.
param([string]$VivadoBin = "C:\Xilinx\Vivado\2024.2\bin", [string]$Python = "python")
$ErrorActionPreference = "Stop"
$root = (Get-Location).Path; $out = Join-Path $root "verification\vivado_xsim"
foreach ($s in "hybrid", "beh") {
  $b = Join-Path $root "build\xsim_pe\$s"; New-Item -ItemType Directory -Force $b | Out-Null
  & $Python gen\gen_popcount.py 64 --outdir $b --alias popcount_core --alias-style $s | Out-Null
  Push-Location $b
  try {
    & (Join-Path $VivadoBin "xvlog.bat") "$root\rtl\cells.v" "pc_${s}_64.v" popcount_core.v "$root\rtl\bnn_pe.v" "$root\tb\tb_bnn_pe.v" | Out-File xvlog.out
    & (Join-Path $VivadoBin "xelab.bat") tb_bnn_pe -s "pe_sim_$s" -timescale 1ns/1ps | Out-File xelab.out
    & (Join-Path $VivadoBin "xsim.bat") "pe_sim_$s" -runall -log (Join-Path $out "bnn_pe_${s}_xsim.log") | Out-Null
  } finally { Pop-Location }
  Select-String -Path (Join-Path $out "bnn_pe_${s}_xsim.log") -Pattern "PASS|FAIL" | ForEach-Object { $_.Line }
}
