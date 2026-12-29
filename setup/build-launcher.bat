@echo off
setlocal
cd /d "%~dp0.." || exit /b 1
if "%~1"=="" (
    gonako-gui build launcher.nako3 --out launcher.exe
) else (
    "%~1" build launcher.nako3 --out launcher.exe
)
exit /b %errorlevel%
