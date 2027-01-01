param([Parameter(Mandatory)][string]$Application)
$ErrorActionPreference = 'Stop'
$PSNativeCommandUseErrorActionPreference = $true
$ext = if ($IsWindows) { '.exe' } else { '' }
$env:BH_CANDIDATE = (Resolve-Path (Join-Path $Application "bloodhand$ext")).Path
$env:BLOODHAND_ASSETS = (Resolve-Path (Join-Path $Application 'assets')).Path
if (!$env:BLOODHAND_BROWSER) {
    $env:BLOODHAND_BROWSER = if ($IsWindows) { "${env:ProgramFiles(x86)}/Microsoft/Edge/Application/msedge.exe" }
        elseif ($IsMacOS) { '/Applications/Google Chrome.app/Contents/MacOS/Google Chrome' }
        else { (Get-Command google-chrome).Source }
}
$trials = Join-Path $env:RUNNER_TEMP "trials$ext"
$run = Join-Path $env:RUNNER_TEMP 'browser-run'
Push-Location bench
try { blood build trials.main --frozen -o $trials } finally { Pop-Location }
& $trials browser $run
$checks = Get-Content "$run/passed.json" -Raw | ConvertFrom-Json
if ($checks.Count -ne 14) { throw "Expected 14 browser checks, got $($checks.Count)" }
