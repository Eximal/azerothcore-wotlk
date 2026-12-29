[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [string] $BinDirectory
)

$ErrorActionPreference = "Stop"
$binPath = (Resolve-Path $BinDirectory).Path
$authExe = Join-Path $binPath "authserver.exe"
$worldExe = Join-Path $binPath "worldserver.exe"
$authConf = Join-Path $binPath "authserver.conf"
$worldConf = Join-Path $binPath "worldserver.conf"
$dataPath = Join-Path $binPath "Data"

foreach ($required in @($authExe, $worldExe, $authConf, $worldConf)) {
    if (-not (Test-Path $required -PathType Leaf)) {
        throw "Erforderliche Datei fehlt: $required"
    }
}

foreach ($folder in @("dbc", "maps", "vmaps", "mmaps")) {
    if (-not (Test-Path (Join-Path $dataPath $folder) -PathType Container)) {
        throw "Client-Daten fehlen: $dataPath\$folder (DataDir in worldserver.conf prüfen)."
    }
}

Write-Host "Starte Authserver aus $binPath"
$auth = Start-Process -FilePath $authExe -WorkingDirectory $binPath -PassThru
Start-Sleep -Seconds 2
if ($auth.HasExited) {
    throw "Authserver wurde direkt beendet. Prüfe die Konsole und authserver.conf."
}

Write-Host "Starte Worldserver. Beide Server laufen in eigenen Konsolenfenstern."
$world = Start-Process -FilePath $worldExe -WorkingDirectory $binPath -PassThru
Write-Host "Authserver PID: $($auth.Id); Worldserver PID: $($world.Id)"
Write-Host "Bei Fehlern Logs und Konsolenmeldungen prüfen; dieses Skript richtet weder Datenbanken noch Accounts ein."

