$ErrorActionPreference = 'Stop'
Push-Location (Split-Path $PSScriptRoot)
try {
    $ruby = Join-Path $env:TEMP 'nau-jekyll-2212/rubyinstaller-3.2.9-1-x64/bin/ruby.exe'
    if (!(Test-Path $ruby)) { $ruby = 'ruby' }
    & $ruby -EUTF-8 scripts/validate.rb
    if ($LASTEXITCODE -ne 0) { throw 'Invalid data' }
} finally {
    Pop-Location
}
