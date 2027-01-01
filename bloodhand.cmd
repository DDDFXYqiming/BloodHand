@echo off
setlocal
set "BH_SH=%BLOODHAND_BASH%"
if defined BH_SH goto run
for %%G in (git.exe) do set "BH_GIT=%%~dp$PATH:G"
if defined BH_GIT if exist "%BH_GIT%..\bin\bash.exe" set "BH_SH=%BH_GIT%..\bin\bash.exe"
if not defined BH_SH if defined BH_GIT if exist "%BH_GIT%..\..\bin\bash.exe" set "BH_SH=%BH_GIT%..\..\bin\bash.exe"
if not defined BH_SH if exist "%ProgramFiles%\Git\bin\bash.exe" set "BH_SH=%ProgramFiles%\Git\bin\bash.exe"
if not defined BH_SH (
    echo Set BLOODHAND_BASH to the full path to Git Bash. 1>&2
    exit /b 1
)
:run
"%BH_SH%" --noprofile --norc "%~dp0bloodhand" %*
exit /b %errorlevel%
