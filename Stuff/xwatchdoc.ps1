# powershell -ExecutionPolicy Bypass -File "C:\Users\winmt\Documents\AHK_AOE4\watchdoc.ps1"

# --- Konfiguration ---
$BasePath   = Split-Path -Parent $MyInvocation.MyCommand.Path
$ScriptPath = Join-Path $BasePath "x_AOE4_38_OneSpace-Templer.ahk"
$IntervalSec = 1
$LogFile     = Join-Path $BasePath "watchdog.log"

function Log {
    param($txt)
    "$((Get-Date).ToString('yyyy-MM-dd HH:mm:ss')) - $txt" |
        Out-File -FilePath $LogFile -Append -Encoding utf8
}

while ($true) {

    # Prüfe: Läuft ein AutoHotkeyU64-Prozess mit GENAU diesem Skript?
    $Running = Get-CimInstance Win32_Process -Filter "Name='AutoHotkeyU64.exe'" |
               Where-Object {
                   $_.CommandLine -match [regex]::Escape($ScriptPath)
               }

    if (-not $Running) {
        Log "Skript läuft nicht. Starte: $ScriptPath"
        try {
            Start-Process $ScriptPath -WorkingDirectory (Split-Path $ScriptPath)
            Log "Skript gestartet."
        } catch {
            Log "Fehler: $($_.Exception.Message)"
        }
    }

    Start-Sleep -Seconds $IntervalSec
}
