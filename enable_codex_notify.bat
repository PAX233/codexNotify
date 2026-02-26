@echo off
setlocal

set "WATCHER_PS=%USERPROFILE%\.codex\scripts\codex-vscode-notify-watcher.ps1"
set "POWERSHELL_EXE=%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe"
set "STARTUP_BAT=%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup\start-codex-vscode-notify-watcher.bat"

if not exist "%WATCHER_PS%" (
  echo [ERROR] Watcher script not found:
  echo %WATCHER_PS%
  exit /b 1
)

> "%STARTUP_BAT%" (
  echo @echo off
  echo start "" "%POWERSHELL_EXE%" -NoLogo -NoProfile -WindowStyle Hidden -ExecutionPolicy Bypass -File "%WATCHER_PS%"
)

start "" "%POWERSHELL_EXE%" -NoLogo -NoProfile -WindowStyle Hidden -ExecutionPolicy Bypass -File "%WATCHER_PS%"

echo [OK] Codex notify enabled.
echo [OK] Startup entry written:
echo %STARTUP_BAT%
echo [OK] Watcher script:
echo %WATCHER_PS%
echo [OK] Watcher start command sent.

endlocal
exit /b 0
