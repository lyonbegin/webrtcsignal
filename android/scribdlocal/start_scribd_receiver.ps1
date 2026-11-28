$ErrorActionPreference = 'Stop'
try {
    $adb = $null
    foreach ($candidate in @((Join-Path $PSScriptRoot 'adb.exe'), (Join-Path (Get-Location) 'adb.exe'))) {
        if (Test-Path $candidate) { $adb = $candidate; break }
    }
    if (-not $adb) { $adb = (Get-Command adb.exe -ErrorAction SilentlyContinue).Source }
    if (-not $adb) { throw 'Place these receiver files beside adb.exe, or run this script from the ADB folder.' }
    if (-not (Test-Path 'D:\')) { throw 'D: drive is not available.' }
    New-Item -ItemType Directory -Force -Path 'D:\Scribd' | Out-Null
    $receiver = Join-Path $PSScriptRoot 'pc_receiver.py'
    if (Get-Command py.exe -ErrorAction SilentlyContinue) {
        & py.exe -3 $receiver --dest 'D:\Scribd' --port 8765 --adb $adb
    } elseif (Get-Command python.exe -ErrorAction SilentlyContinue) {
        & python.exe $receiver --dest 'D:\Scribd' --port 8765 --adb $adb
    } else { throw 'Python 3 is required (the same Python used for the previous receiver).' }
    if ($LASTEXITCODE -ne 0) { throw 'Receiver stopped with an error. See the message above.' }
} catch {
    Write-Host $_ -ForegroundColor Red
    Read-Host 'Press Enter to close'
    exit 1
}
