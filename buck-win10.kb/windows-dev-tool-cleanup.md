---
cwd: /home/bukzor
session:
  uuid: # chronological; append your uuid when picking this entry up
    - 905b4693-3c70-4495-94d9-c506d437ff1c
  started: 2026-11-29T16:16:09+00:00
  ended: null
---
# Windows dev-tool cleanup

The user does their technical work in WSL and wants Windows-side developer
tools cut to "minimum (but no further)". That means keeping only what
connects WSL work to Windows. Scripts, logs and `winget list` snapshots are
in `windows-dev-tool-cleanup.kb/`.

## Kept on Windows, and why

- **uv** (`astral-sh.uv`) and the `cpython-3.14.4-windows-x86_64-none` it
  manages: `~/claude/deadlock/bin/winpy` runs `bukzor-dllscan`, whose
  kernel32 calls need a Windows Python, through `uv.exe`. The pinned
  interpreter is part of the scan's input, so bumping it rebuilds every facet.
- **WinDbg**: reads the `*.mdmp` crash dumps that winpy collects.

## Removed

- The user, by hand through UniGetUI, 2026-11-29 10:05-10:08 CST: Git, GitHub
  CLI, GitHub Desktop, Python Launcher, Neovim, Meson, Godot, GDScript
  Formatter, Windows-side Claude Code, Outlook (new), Windows Installation
  Assistant.
- Step `001-uninstall.sh`, run with every confidence tier, the low tier
  included:
  - rustup (`self uninstall`, which also took ~2.6 GB of `.cargo` and `.rustup`)
  - neovim-qt, Python Install Manager and its pythoncore-3.14
  - JDK 17 and both JDK 18 installs
  - PyCharm 2023.1, Vim 8.2, tmux-windows, Android Studio 2021.2
  - VS Build Tools 2022, VS Remote Tools

  VS Community, the .NET SDK and both Windows SDKs were gone before their
  lines ran, most likely removed along with Build Tools.

## Findings (signed: this session)

- Windows keeps no single uninstall history. Combined, these give a full one:
  - winget's per-command logs, in
    `%LOCALAPPDATA%\Packages\Microsoft.DesktopAppInstaller_8wekyb3d8bbwe\LocalState\DiagOutputDir`,
    record every package, including installers that aren't MSI (Git,
    GitHub Desktop);
  - `MsiInstaller` events 1034 and 11724 in the Application log;
  - the `AppXDeploymentServer` Operational log, for MSIX packages.
- A winget "Successfully uninstalled" can be false. Npcap's NSIS uninstaller
  returned at once and removed nothing. The Vulkan SDK's maintenance tool
  removed its files but left an HKCU uninstall entry (`xx{f1455f94-...}`) and
  an empty `D:\lib\VulkanSDK`.
- IncrediBuild's uninstall entry points at a `D:\Program Files (x86)\IncrediBuild\Install.exe`
  that no longer exists, so winget reports `0x800401f5 Application not found`.
- MSI error 1603 on a UniGetUI silent uninstall went away on retry, most
  likely elevated.
- WSL interop forwards stdin to every Windows `.exe`, and the program
  consumes it whether or not it reads it (tested: reg.exe, cmd.exe,
  where.exe, powershell.exe). In a script fed to bash on stdin, which
  includes Claude Code's `Bash()`, every later line silently fails to run.
  Recorded in `~/.claude/must-read.kb/before/running-a-Windows-exe-or-PowerShell-from-WSL.md`.
- Running PowerShell from WSL needs no `-ExecutionPolicy Bypass`, no
  `-NoProfile`, and no staging into `%TEMP%`, even elevated. What makes this
  work is the `wsl.localhost` Intranet-zone entry, now kept in
  `~/.config/intent.d/wsl-share-in-intranet-zone/windows.reg`. Deleting it
  makes RemoteSigned refuse WSL scripts. `~/bin/wsl-only/powershell` is the
  shim.

## Open

- [ ] Run `003-cleanup.sh` (one UAC prompt): Npcap's interactive uninstaller,
  Windows SDK AddOn, VS Installer, the orphaned IncrediBuild and Vulkan
  entries, the empty Vulkan folder, and the User PATH entries that point to
  nothing (Python\bin, PyCharm\bin, `C:\tools\neovim\...`, and the duplicate
  WindowsApps). Write its log to `003-cleanup.log`. It exports the registry
  keys it deletes to `003-cleanup.d/backup/` first.
- [ ] Optional: deduplicate the Machine PATH (`C:\WINDOWS\*` appears three
  times). Needs admin and affects every process, which is why the script
  leaves it out.
- [ ] Check whether anything relied on the Windows-side Claude Code. The
  reunify todo `2026-11-18-011-claude-on-path-ci-and-defects.md` mentions it.
