# codex_notify

One-click enable/disable package for Codex completion notifications on Windows.

## What Is Included

- `enable_codex_notify.bat`
  - Starts the watcher in background.
  - Writes a startup entry so it auto-starts after reboot.
- `disable_codex_notify.bat`
  - Removes startup entry.
  - Stops running watcher process.

## Cross-PC Conditions (Important)

These scripts can work across different Windows PCs and usernames because they use:

- `%USERPROFILE%` for user-home paths
- `%SystemRoot%` for PowerShell path

But they still require all of the following:

1. Windows OS (PowerShell available).
2. Watcher script exists at:
   - `%USERPROFILE%\.codex\scripts\codex-vscode-notify-watcher.ps1`
3. Codex session files exist under:
   - `%USERPROFILE%\.codex\sessions`
4. You use Codex via VS Code extension or Codex CLI with local session files.
5. Optional for Windows toast popup:
   - PowerShell module `BurntToast` installed.
   - Without it, beep fallback can still work.

## Quick Start

1. Put this `codex_notify` folder anywhere on your PC.
2. Double-click `enable_codex_notify.bat`.
3. Run a short Codex task in VS Code.
4. On completion, you should hear sound and/or see toast.
5. To disable, double-click `disable_codex_notify.bat`.

## How To Customize Absolute Paths

Default scripts already use relative user paths. If your environment is custom, edit these variables in `enable_codex_notify.bat`:

```bat
set "WATCHER_PS=%USERPROFILE%\.codex\scripts\codex-vscode-notify-watcher.ps1"
set "POWERSHELL_EXE=%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe"
set "STARTUP_BAT=%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup\start-codex-vscode-notify-watcher.bat"
```

Example: watcher script stored on `D:\tools`:

```bat
set "WATCHER_PS=D:\tools\codex-vscode-notify-watcher.ps1"
```

No other change is required.

## Recommended Setup For New PC

1. Install VS Code + OpenAI Codex extension.
2. Install Codex CLI (if you use CLI flow).
3. Ensure `%USERPROFILE%\.codex\scripts\codex-vscode-notify-watcher.ps1` exists.
4. (Optional) Install BurntToast:

```powershell
Install-Module BurntToast -Scope CurrentUser -Force
```

5. Run `enable_codex_notify.bat`.

## Troubleshooting

If notification does not fire:

1. Check watcher process:
   - `Get-CimInstance Win32_Process | ? { $_.CommandLine -like '*codex-vscode-notify-watcher.ps1*' }`
2. Check startup file:
   - `%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup\start-codex-vscode-notify-watcher.bat`
3. Check watcher logs:
   - `%USERPROFILE%\.codex\log\codex-vscode-notify-watcher.log`
4. Check notify logs:
   - `%USERPROFILE%\.codex\log\codex-notify.log`
5. Re-run:
   - `disable_codex_notify.bat` then `enable_codex_notify.bat`

## Use AI To Solve Config Faster (Recommended)

When stuck, paste this template to AI:

```text
I am configuring codex_notify on Windows.

Current files:
- enable_codex_notify.bat
- disable_codex_notify.bat
- watcher script path: %USERPROFILE%\.codex\scripts\codex-vscode-notify-watcher.ps1

Symptoms:
- (describe what does not work)

Logs:
- %USERPROFILE%\.codex\log\codex-vscode-notify-watcher.log
- %USERPROFILE%\.codex\log\codex-notify.log

Please give me:
1) root cause
2) exact command-level fix
3) verification steps
```

Good AI targets:

- Codex (inside VS Code)
- ChatGPT
- Claude
- Copilot Chat

