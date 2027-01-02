$ErrorActionPreference = 'Stop'
$root = (Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '..\..')).Path
$launcher = (Resolve-Path -LiteralPath (Join-Path $root 'bloodhand.cmd')).Path
$icon = (Resolve-Path -LiteralPath (Join-Path $root 'desktop\bloodhand.ico')).Path
$previousIcon = Join-Path $root 'assets\bloodhand.ico'
$desktop = [Environment]::GetFolderPath([Environment+SpecialFolder]::DesktopDirectory)
$link = Join-Path $desktop 'BloodHand.lnk'
$shell = New-Object -ComObject WScript.Shell
$entry = $shell.CreateShortcut($link)
if ((Test-Path -LiteralPath $link) -and $entry.IconLocation -notin @("$icon,0", "$icon, 0", "$previousIcon,0", "$previousIcon, 0")) {
    throw "A different shortcut already exists at $link"
}
$entry.Description = 'BloodHand Desktop'
$entry.TargetPath = Join-Path $env:SystemRoot 'System32\conhost.exe'
$entry.WorkingDirectory = $root
$entry.Arguments = '--headless "{0}" /d /s /c ""{1}" desktop <nul >nul 2>&1"' -f (Join-Path $env:SystemRoot 'System32\cmd.exe'), $launcher
$entry.IconLocation = "$icon,0"
$entry.WindowStyle = 1
$entry.Save()
$shell.CreateShortcut($link) | Select-Object FullName,WorkingDirectory,TargetPath,Arguments,IconLocation
