@echo off
setlocal
cd /d "%~dp0.." || exit /b 1
where.exe node.exe >nul 2>&1 || exit /b 1
where.exe npm.cmd >nul 2>&1 || exit /b 1
if exist "node_modules\nadesiko3\src\cnako3.mjs" exit /b 0
"bin\7z.exe" x -y "setup\node_modules.7z"
exit /b %errorlevel%
