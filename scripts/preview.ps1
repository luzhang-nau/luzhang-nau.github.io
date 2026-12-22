$ErrorActionPreference = 'Stop'
& "$PSScriptRoot/build.ps1"
python "$PSScriptRoot/offline.py"
if ($LASTEXITCODE -ne 0) { throw 'Preview failed' }
Invoke-Item -LiteralPath (Join-Path $PSScriptRoot '../local/preview-site/index.html')
