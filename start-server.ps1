# Local preview server (needed because ES modules cannot be loaded via file://)
$port = 8765
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
Write-Host "Preview: http://127.0.0.1:$port/"
Write-Host "Press Ctrl+C to stop."
Push-Location $root
python -m http.server $port --bind 127.0.0.1
Pop-Location
