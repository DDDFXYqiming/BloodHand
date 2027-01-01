$ErrorActionPreference = 'Stop'
$PSNativeCommandUseErrorActionPreference = $true
$lock = Get-Content upstream.lock.json -Raw | ConvertFrom-Json
$version = $lock.toolchain.version
if ($version -notmatch '^\d+\.\d+\.\d+$' -or $version -ne $lock.toolchain.std) { throw 'Invalid SDK or standard library version' }
$arch = [Runtime.InteropServices.RuntimeInformation]::OSArchitecture.ToString()
$platform = if ($IsWindows -and $arch -eq 'X64') { 'windows-x86_64.zip' }
            elseif ($IsLinux -and $arch -eq 'X64') { 'linux-x86_64.tar.gz' }
            elseif ($IsLinux -and $arch -eq 'Arm64') { 'linux-arm64.tar.gz' }
            elseif ($IsMacOS -and $arch -eq 'Arm64') { 'macos-arm64.tar.gz' }
            else { throw "No locked Blood SDK for $arch on this OS" }
$archive = "blood-$version-$platform"
$sdk = Join-Path $env:RUNNER_TEMP "sdk-$version"
$path = Join-Path $env:RUNNER_TEMP $archive
New-Item $sdk -ItemType Directory -Force | Out-Null
curl --fail --location --silent --show-error --retry 4 --proto '=https' "https://github.com/anomalyco/blood/releases/download/v$version/$archive" -o $path
if ((Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash -ne $lock.toolchain.archives.$platform) { throw "SHA256 mismatch for $archive" }
if ($IsWindows) {
    Expand-Archive -LiteralPath $path -DestinationPath $sdk
    $bin = Join-Path $sdk 'bin'
    $std = Join-Path $sdk 'share/blood/std-store'
    $bash = Join-Path $env:ProgramFiles 'Git/bin/bash.exe'
} else {
    tar -xzf $path -C $sdk
    $bin = $sdk
    $std = Join-Path $sdk 'std-store'
    $bash = '/bin/bash'
}
if (!(Test-Path "$std/sysroot.k2") -or !(Test-Path $bash)) { throw 'Missing standard library or Bash' }
$env:PATH = $bin + [IO.Path]::PathSeparator + $env:PATH
$bin >> $env:GITHUB_PATH
$env:BLOOD_STD_STORE = $std
$env:BLOOD_CACHE_DIR = Join-Path $env:RUNNER_TEMP 'blood-cache'
$env:BLOODHAND_HOME = Join-Path $env:RUNNER_TEMP 'bloodhand-home'
$env:BLOODHAND_BASH = $bash
$env:BLOODHAND_ASSETS = Join-Path $PWD 'assets'
$reported = blood --version
Write-Host $reported
if (($reported -split ' ')[1] -ne $version) { throw 'Unexpected Blood version' }
clang --version
wasm-ld --version
blood pkg fetch
blood pkg fetch --offline --frozen
git diff --exit-code -- package.lock
$env:BLOOD_OFFLINE = '1'
foreach ($name in 'BLOOD_STD_STORE','BLOOD_CACHE_DIR','BLOOD_OFFLINE','BLOODHAND_ASSETS','BLOODHAND_HOME','BLOODHAND_BASH') {
    "$name=$([Environment]::GetEnvironmentVariable($name))" >> $env:GITHUB_ENV
}
