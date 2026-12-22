$ErrorActionPreference = 'Stop'
Push-Location (Split-Path $PSScriptRoot)
$oldLib = $env:RUBYLIB
try {
    & "$PSScriptRoot/check.ps1"
    $portable = Join-Path $env:TEMP 'nau-jekyll-2212/rubyinstaller-3.2.9-1-x64'
    if (Test-Path "$portable/bin/ruby.exe") {
        $env:RUBYLIB = ((Get-Item "$portable/lib/ruby/gems/3.2.0/gems/*/lib").FullName -join ';').Replace('\','/')
        & "$portable/bin/ruby.exe" -EUTF-8 scripts/build.rb
    } else {
        bundle exec jekyll build
    }
    if ($LASTEXITCODE -ne 0) { throw 'Build failed' }
    python scripts/check.py
    if ($LASTEXITCODE -ne 0) { throw 'Check failed' }
} finally {
    $env:RUBYLIB = $oldLib
    Pop-Location
}
