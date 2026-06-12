$port = 8000
$root = Split-Path -Parent $MyInvocation.MyCommand.Path

Write-Host "Starting local server for portfolio preview..."
Write-Host "Folder: $root"
Write-Host "Open this in your browser: http://localhost:$port"

if (Get-Command python -ErrorAction SilentlyContinue) {
    Set-Location $root
    python -m http.server $port
    exit $LASTEXITCODE
}

if (Get-Command py -ErrorAction SilentlyContinue) {
    Set-Location $root
    py -m http.server $port
    exit $LASTEXITCODE
}

Write-Host ""
Write-Host "Python was not found on this system."
Write-Host "Install Python, then run this file again."
