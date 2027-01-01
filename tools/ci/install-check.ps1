param([Parameter(Mandatory)][string]$Packages)
$ErrorActionPreference = 'Stop'
$PSNativeCommandUseErrorActionPreference = $true
$archives = (Resolve-Path $Packages).Path
$version = (Get-Content upstream.lock.json -Raw | ConvertFrom-Json).version
$test = Join-Path $env:RUNNER_TEMP ('archive-test-' + [Guid]::NewGuid().ToString('N'))
$extension = if ($IsWindows) { 'zip' } elseif ($IsLinux) { 'tar.gz' } else { 'zip' }
$package = @(Get-ChildItem -LiteralPath $archives -File | Where-Object { $_.Name.EndsWith("-$version.$extension") })
if ($package.Count -ne 1) { throw 'Expected a single portable archive' }
$sha = (Get-FileHash -LiteralPath $package[0].FullName -Algorithm SHA256).Hash.ToLowerInvariant()
$name = $package[0].Name
$manifest = Join-Path $test 'SHA256SUMS-desktop.txt'
$destination = Join-Path $test 'installation test'
New-Item -ItemType Directory -Path $test | Out-Null
Copy-Item -LiteralPath $package[0].FullName -Destination $test
$env:BLOODHAND_VERSION = $version
$env:BLOODHAND_ARCHIVES = $test
function Invoke-Installer {
    if ($IsWindows) { & ./tools/install.ps1 -Archives $test -Destination $destination }
    else { bash tools/install.sh $destination }
}
try {
    foreach ($invalid in @('',"$sha  $name`n$sha  $name",(('0' * 64) + "  $name"))) {
        Set-Content -LiteralPath $manifest -Value $invalid -Encoding ascii
        $rejected = $false
        try { Invoke-Installer } catch { $rejected = $true }
        if (!$rejected -or (Test-Path $destination)) { throw 'Installed without a unique valid checksum' }
    }
    foreach ($separator in @('  ',' *')) {
        Set-Content -LiteralPath $manifest -Value "$sha$separator$name" -Encoding ascii
        Invoke-Installer
        if (!(Test-Path $destination)) { throw 'Missing installation' }
        $refused = $false
        try { Invoke-Installer } catch { $refused = $true }
        if (!$refused) { throw 'Overwrote an existing installation' }
        Remove-Item -LiteralPath $destination -Recurse -Force
    }
    Write-Host 'Validated both manifest formats, rejected missing, duplicate and incorrect digests and preserved an existing directory.'
} finally { Remove-Item -LiteralPath $test -Recurse -Force }
exit 0
