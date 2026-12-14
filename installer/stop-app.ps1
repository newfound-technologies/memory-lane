# Memory Lane - closes any running Memory Lane program before an install or update, so files can be replaced.
param([string]$InstallDir)
$venv = (Join-Path $InstallDir "venv") + "\"
try {
    Get-CimInstance Win32_Process | Where-Object { $_.ExecutablePath -and $_.ExecutablePath.StartsWith($venv, [StringComparison]::OrdinalIgnoreCase) } | ForEach-Object { Stop-Process -Id $_.ProcessId -Force -ErrorAction SilentlyContinue }
} catch {}
Start-Sleep -Seconds 2
exit 0
