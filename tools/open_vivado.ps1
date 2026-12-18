# opens vivado with the project for a topic folder (makes it first time)
# usage: ..\tools\open_vivado.ps1            from inside a topic folder
#        .\tools\open_vivado.ps1 01-d-flip-flop
param([string]$Folder = (Get-Location).Path)

$ErrorActionPreference = 'Stop'
if (-not (Test-Path $Folder)) {
    New-Item -ItemType Directory $Folder | Out-Null
    Write-Host "made new folder $Folder"
}
$dir = (Resolve-Path $Folder).Path
$bin = Get-ChildItem 'C:\AMDDesignTools\*\Vivado\bin', 'C:\Xilinx\*\Vivado\bin' -Directory -ErrorAction SilentlyContinue |
       Sort-Object FullName -Descending | Select-Object -First 1
if (-not $bin) { throw 'vivado not found' }

Push-Location $dir
& "$($bin.FullName)\vivado.bat" -mode gui -nojournal -nolog -source "$PSScriptRoot\make_project.tcl" -tclargs $dir
Pop-Location
