# runs the dff sim with vivado xsim
#   .\run_xsim.ps1        text output
#   .\run_xsim.ps1 -Gui   opens the waveform
param([switch]$Gui)

$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot

$bin = Get-ChildItem 'C:\AMDDesignTools\*\Vivado\bin', 'C:\Xilinx\*\Vivado\bin', 'C:\Xilinx\Vivado\*\bin' -Directory -ErrorAction SilentlyContinue |
       Sort-Object FullName -Descending | Select-Object -First 1
if (-not $bin) { throw 'vivado not found' }

& "$($bin.FullName)\xvlog.bat" dff.v tb_dff.v                        # compile
& "$($bin.FullName)\xelab.bat" tb_dff -debug typical -s tb_dff_sim   # elaborate
if ($Gui) {
    & "$($bin.FullName)\xsim.bat" tb_dff_sim -gui
} else {
    & "$($bin.FullName)\xsim.bat" tb_dff_sim -runall
}
