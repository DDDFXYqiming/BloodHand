@echo off
setlocal
set "BLOODHAND_ASSETS=%~dp0assets"
set "BLOODHAND_DESKTOP=%~dp0bloodhand-desktop.exe"
start "" /min "%~dp0bloodhand.exe" desktop
