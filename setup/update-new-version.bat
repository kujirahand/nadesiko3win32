@echo off
setlocal
cd /d "%~dp0.." || goto :failed

echo --- 現在のバージョン ---
call "bin\cnako3.bat" --version || goto :failed

echo --- なでしこ3を更新します ---
call npm.cmd install nadesiko3@latest || goto :failed

echo --- 更新後のバージョン ---
call "bin\cnako3.bat" --version || goto :failed
pause
exit /b 0

:failed
echo --- なでしこ3の更新に失敗しました。上のエラーを確認してください。 ---
pause
exit /b 1
