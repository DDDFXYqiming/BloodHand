param([string]$Stage = 'stage', [string]$Output = 'packages')
$ErrorActionPreference = 'Stop'
$PSNativeCommandUseErrorActionPreference = $true
$version = (Get-Content upstream.lock.json -Raw | ConvertFrom-Json).version
if ($version -notmatch '^\d+\.\d+\.\d+$') { throw 'Expected a numeric version' }
if ($env:GITHUB_REF_TYPE -eq 'tag' -and $env:GITHUB_REF_NAME -ne "v$version") { throw 'Tag mismatch' }
$root = (New-Item -ItemType Directory -Path $Stage).FullName
$out = (New-Item -ItemType Directory -Path $Output).FullName
$ext = if ($IsWindows) { '.exe' } else { '' }
$flags = @('--frozen','--release','--opt','3','--lto','thin')
blood build bloodhand.main @flags -o "$root/bloodhand$ext"
Push-Location desktop
try { blood build bloodhand_desktop.main @flags -o "$root/bloodhand-desktop$ext" } finally { Pop-Location }
Copy-Item assets $root -Recurse
Remove-Item "$root/assets/vendor/WebView2Loader-arm64.dll"
if (!$IsWindows) { Remove-Item "$root/assets/vendor/WebView2Loader-x64.dll" }
Push-Location web
try { blood build bloodhand_web.root --frozen -o "$root/assets/app.wasm" --emit cdylib --target wasm32-unknown-unknown --opt 3 } finally { Pop-Location }
Copy-Item LICENSE,THIRD_PARTY_NOTICES.md $root
Copy-Item desktop/vendor/ui-desktop/LICENSE "$root/Blood-Desktop.LICENSE"
Copy-Item tools/release/portable.md "$root/README.md"
if ($IsWindows) { Copy-Item 'tools/release/Start BloodHand.cmd' $root }
Remove-Item Env:BLOODHAND_ASSETS -ErrorAction SilentlyContinue
Remove-Item Env:BLOODHAND_DESKTOP -ErrorAction SilentlyContinue
function Test-BloodHandVersion([string]$Path) {
    $result = & "$Path/bloodhand$ext" --version
    if ($result -ne "bloodhand $version") { throw "Unexpected version $result" }
}
Test-BloodHandVersion $root
if ($IsMacOS) {
    foreach ($entry in 'bloodhand','bloodhand-desktop') { codesign --force --sign - "$root/$entry" }
}
Push-Location $root
try {
    $files = Get-ChildItem -Recurse -File | Sort-Object FullName
    $manifest = foreach ($file in $files) {
        $relative = [IO.Path]::GetRelativePath($root, $file.FullName).Replace('\','/')
        $hash = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash.ToLowerInvariant()
        "$hash  $relative"
    }
    [IO.File]::WriteAllText("$root/SHA256SUMS",($manifest -join "`n") + "`n")
} finally { Pop-Location }
if ($IsWindows) {
    $zip = "$out/BloodHand-Windows-x64-$version.zip"
    [IO.Compression.ZipFile]::CreateFromDirectory($root, $zip)
    $check = Join-Path $env:RUNNER_TEMP 'portable test'
    Expand-Archive -LiteralPath $zip -DestinationPath $check
    Test-BloodHandVersion $check
    $iscc = "${env:ProgramFiles(x86)}/Inno Setup 6/ISCC.exe"
    if (!(Test-Path $iscc)) { $iscc = (Get-Command ISCC.exe).Source }
    & $iscc /Qp "/DAppVersion=$version" "/DAppRoot=$root" "/O$out" tools/release/windows.iss
    $install = Join-Path $env:RUNNER_TEMP 'installed test'
    $silent = @('/VERYSILENT','/SUPPRESSMSGBOXES','/NORESTART','/SP-')
    $setup = Start-Process "$out/BloodHand-Setup-$version.exe" -ArgumentList ($silent + "/DIR=`"$install`"") -PassThru -Wait
    if ($setup.ExitCode -ne 0) { throw 'Installer failed' }
    Test-BloodHandVersion $install
    $uninstall = Start-Process "$install/unins000.exe" -ArgumentList $silent -PassThru -Wait
    if ($uninstall.ExitCode -ne 0 -or (Test-Path "$install/bloodhand.exe")) { throw 'Uninstaller failed' }
} elseif ($IsLinux) {
    bash tools/release/linux.sh $version $root $out
} elseif ($IsMacOS) {
    bash tools/release/macos.sh $version $root $out
}
