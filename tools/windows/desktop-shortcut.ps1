$ErrorActionPreference = 'Stop'
$root = (Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '..\..')).Path
$launcher = (Resolve-Path -LiteralPath (Join-Path $root 'bloodhand.cmd')).Path
$icon = (Resolve-Path -LiteralPath (Join-Path $root 'assets\bloodhand.ico')).Path
$desktop = [Environment]::GetFolderPath([Environment+SpecialFolder]::DesktopDirectory)
$link = Join-Path $desktop 'BloodHand.lnk'
$shell = New-Object -ComObject WScript.Shell
$entry = $shell.CreateShortcut($link)
if ((Test-Path -LiteralPath $link) -and $entry.IconLocation -ne "$icon,0" -and $entry.IconLocation -ne "$icon, 0") {
    throw "A different shortcut already exists at $link"
}
$entry.Description = 'BloodHand Desktop'
$entry.TargetPath = Join-Path $env:SystemRoot 'System32\WindowsPowerShell\v1.0\powershell.exe'
$entry.WorkingDirectory = $root
$name = $launcher.Replace("'", "''")
$entry.Arguments = "-NoLogo -NoProfile -NonInteractive -WindowStyle Hidden -Command `"Start-Process -WindowStyle Hidden -FilePath '$name' -ArgumentList 'desktop'`""
$entry.IconLocation = "$icon,0"
$entry.WindowStyle = 7
$entry.Save()
$shell.CreateShortcut($link) | Select-Object FullName,WorkingDirectory,TargetPath,Arguments,IconLocation
