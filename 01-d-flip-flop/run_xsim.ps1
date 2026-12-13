# Simulate lesson 01 with Vivado's simulator (xsim), no GUI needed.
# Usage:   .\run_xsim.ps1          (text output only)
#          .\run_xsim.ps1 -Gui     (also opens the waveform window)
param([switch]$Gui)

$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot

# Find Vivado's bin folder (newest version under C:\AMDDesignTools or C:\Xilinx)
$bin = Get-ChildItem 'C:\AMDDesignTools\*\Vivado\bin', 'C:\Xilinx\*\Vivado\bin', 'C:\Xilinx\Vivado\*\bin' -Directory -ErrorAction SilentlyContinue |
       Sort-Object FullName -Descending | Select-Object -First 1
if (-not $bin) { throw 'Vivado not found. Install it to C:\AMDDesignTools first.' }

& "$($bin.FullName)\xvlog.bat" dff.v tb_dff.v          # 1. compile the Verilog files
& "$($bin.FullName)\xelab.bat" tb_dff -debug typical -s tb_dff_sim   # 2. elaborate (connect everything into one model)
if ($Gui) {
    & "$($bin.FullName)\xsim.bat" tb_dff_sim -gui        # 3a. run with the waveform window
} else {
    & "$($bin.FullName)\xsim.bat" tb_dff_sim -runall     # 3b. run and print $monitor output
}
