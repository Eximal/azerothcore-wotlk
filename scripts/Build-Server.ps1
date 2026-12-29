[CmdletBinding()]
param(
    [string] $BuildDirectory = ".\build",
    [string] $InstallDirectory = ".\install",
    [ValidateRange(1, 64)]
    [int] $Parallel = 2,
    [ValidateSet("Debug", "RelWithDebInfo", "Release")]
    [string] $Configuration = "RelWithDebInfo"
)

$ErrorActionPreference = "Stop"
$sourceRoot = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path
$buildPath = [System.IO.Path]::GetFullPath((Join-Path $sourceRoot $BuildDirectory))
$installPath = [System.IO.Path]::GetFullPath((Join-Path $sourceRoot $InstallDirectory))

if (-not (Test-Path (Join-Path $sourceRoot "CMakeLists.txt"))) {
    throw "CMakeLists.txt fehlt im Repository-Stamm: $sourceRoot"
}

$cmake = Get-Command cmake -ErrorAction SilentlyContinue
if (-not $cmake) {
    throw "CMake wurde nicht im PATH gefunden. Installiere CMake und öffne PowerShell neu."
}

Write-Host "Quelle:       $sourceRoot"
Write-Host "Build:        $buildPath"
Write-Host "Installation: $installPath"
Write-Host "Konfiguration: $Configuration"

& $cmake.Source -S $sourceRoot -B $buildPath -G "Visual Studio 17 2022" -A x64 `
    "-DCMAKE_INSTALL_PREFIX=$installPath" `
    "-DCMAKE_BUILD_TYPE=$Configuration" `
    "-DSCRIPTS=static" `
    "-DMODULES=static"
if ($LASTEXITCODE -ne 0) {
    throw "CMake-Konfiguration fehlgeschlagen (Exitcode $LASTEXITCODE). Prüfe die zuerst gemeldete fehlende Abhängigkeit."
}

& $cmake.Source --build $buildPath --config $Configuration --target install --parallel $Parallel
if ($LASTEXITCODE -ne 0) {
    throw "AzerothCore-Build fehlgeschlagen (Exitcode $LASTEXITCODE)."
}

Write-Host "Build und Installation erfolgreich: $installPath" -ForegroundColor Green

