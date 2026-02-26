@echo off
setlocal

set "STARTUP_BAT=%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup\start-codex-vscode-notify-watcher.bat"

if exist "%STARTUP_BAT%" (
  del /f /q "%STARTUP_BAT%" >nul 2>nul
)

for /f %%I in ('powershell -NoLogo -NoProfile -Command "$procs = Get-CimInstance Win32_Process; foreach ($p in $procs) { if ($p.Name -eq 'powershell.exe' -and $p.CommandLine -like '*-File*codex-vscode-notify-watcher.ps1*' -and $p.CommandLine -notlike '*-Command*') { $p.ProcessId } }"') do (
  taskkill /PID %%I /F >nul 2>nul
)

echo [OK] Codex notify disabled.
echo [OK] Startup entry removed (if it existed).
echo [OK] Watcher processes terminated (if any).

endlocal
exit /b 0
