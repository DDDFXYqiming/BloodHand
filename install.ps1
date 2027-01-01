[CmdletBinding()]
param(
    [ValidatePattern('^\d+\.\d+\.\d+$')][string]$Version = '0.2.2',
    [string]$Destination = "$env:LOCALAPPDATA\Programs\BloodHand-Portable\$Version",
    [string]$Archives = ''
)
$ErrorActionPreference = 'Stop'
if ($env:OS -ne 'Windows_NT' -or ![Environment]::Is64BitOperatingSystem) { throw 'Requires 64-bit Windows' }
if (![IO.Path]::IsPathRooted($Destination) -or (Test-Path -LiteralPath $Destination)) { throw 'Choose a new absolute installation path' }
$parent = Split-Path -Parent $Destination
$work = Join-Path $parent ('.bloodhand-' + [Guid]::NewGuid().ToString('N'))
$zip = "BloodHand-Windows-x64-$Version.zip"
$manifest = 'SHA256SUMS-desktop.txt'
$base = "https://github.com/DDDFXYqiming/BloodHand/releases/download/v$Version"
New-Item -ItemType Directory -Path $work -Force | Out-Null
try {
    foreach ($name in $zip, $manifest) {
        $target = Join-Path $work $name
        if ($Archives) { Copy-Item -LiteralPath (Join-Path $Archives $name) -Destination $target }
        else { Invoke-WebRequest -UseBasicParsing -Uri "$base/$name" -OutFile $target }
    }
    $escaped = [regex]::Escape($zip)
    $digests = @(foreach ($line in (Get-Content -LiteralPath (Join-Path $work $manifest))) {
        if ($line -match "^([0-9a-fA-F]{64}) [ *]$escaped`$") { $Matches[1] }
    })
    $source = Join-Path $work $zip
    if ($digests.Count -ne 1 -or $digests[0] -ne (Get-FileHash -LiteralPath $source -Algorithm SHA256).Hash) { throw 'Missing or invalid SHA-256 digest' }
    $app = Join-Path $work 'app'
    Expand-Archive -LiteralPath $source -DestinationPath $app
    $previousHome = $env:BLOODHAND_HOME
    $previousAssets = $env:BLOODHAND_ASSETS
    try {
        $env:BLOODHAND_HOME = Join-Path $work 'check'
        $env:BLOODHAND_ASSETS = Join-Path $app 'assets'
        $actual = & (Join-Path $app 'bloodhand.exe') --version
        if ($LASTEXITCODE -ne 0 -or $actual -ne "bloodhand $Version") { throw 'Unexpected version' }
    } finally {
        $env:BLOODHAND_HOME = $previousHome
        $env:BLOODHAND_ASSETS = $previousAssets
    }
    [IO.Directory]::Move($app, $Destination)
    Write-Host "Installed BloodHand $Version. Open $Destination\Start BloodHand.cmd"
} finally { Remove-Item -LiteralPath $work -Recurse -Force }
