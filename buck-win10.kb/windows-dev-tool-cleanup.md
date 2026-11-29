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
- Step `005-uninstall-junk.sh`, the non-developer items the user picked
  from `004`'s list. All 11 are confirmed gone in `006`'s list:
  - Backup and Sync from Google, EdgeDeflector
  - Windows PC Health Check (both installs)
  - Paint 3D, Microsoft People
  - CurseForge, Overwolf, U.GG, r2modman, UWPHook

  Overwolf's uninstaller finishes in the background: right after the run,
  `winget list` still showed it and CurseForge, and a few minutes later both
  were gone.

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

- [x] `003-cleanup.sh` ran 12:06-12:33 CST with no failures. Afterward I
  confirmed each target is gone:
  - the Npcap uninstall entry, its driver service and `npcap.sys`
  - Windows SDK AddOn and VS Installer (`winget list` and their install
    folder)
  - the IncrediBuild and Vulkan uninstall entries
  - `D:\lib\VulkanSDK`

  The User PATH now holds only folders that exist. Npcap's uninstaller left
  its own log behind in `C:\Program Files\Npcap\`; it is kept as
  `003-cleanup.d/npcap-uninstall.log` (UTF-16, raw), and the folder was then
  deleted, elevated. The deleted registry keys are in
  `003-cleanup.d/backup/`.
- [ ] Shells already running in WSL still carry the removed Windows PATH
  entries (Python\bin, PyCharm, `C:\tools\neovim`, `.cargo\bin`, Oracle's
  `javapath`), because WSL copies the Windows PATH when it starts. They
  clear on the next `wsl --shutdown` or reboot.
- [x] Step `007-restore-r2modman-clean-ugg.sh`: r2modman reinstalled with
  `winget install ebkr.r2modman`. The user's son's friends may use it, and
  its profiles (`%APPDATA%\r2modmanPlus-local`, 18 GB, almost all Risk of
  Rain 2, last modified 2026-11-22) were never touched. `%APPDATA%\u.gg`
  (1.2 GB) deleted.
- [x] Step `008-delete-overwolf-leftovers.ps1` (the user agreed; unused since
  2022). All three folders are confirmed gone:
  - `C:\Program Files (x86)\Overwolf`, 248 MB
  - `%LOCALAPPDATA%\Overwolf`
  - `%USERPROFILE%\curseforge`, 691 MB of Minecraft instances last modified
    2022-05-15

  It took three tries, all in the log. First, Steam's `steamwebhelper` still
  had Overwolf's overlay DLLs (`ow-graphics-vulkan.dll`, `ow-graphics-hook64.dll`)
  loaded, injected before the uninstall; the user quit Steam. Second, the
  uninstaller's own `OverwolfBrowser.exe` and `OWUninstallMenu.exe`, started
  at 12:48 during step 005, were still running elevated and holding
  `chrome_elf.dll`. Stopping them, elevated, let the uninstaller finish its
  own cleanup: the final rerun found all three folders already gone. No
  Vulkan implicit-layer registration had survived. If CurseForge is ever
  wanted again, `winget install Overwolf.CurseForge` is the standalone app,
  with no Overwolf platform needed.
- [ ] Remaining candidates from `004`'s list, not yet ruled on:
  `vs_CoreEditorFonts` (a Visual Studio leftover); the legacy "Windows
  Subsystem for Linux Update" and "WSLg Preview" packages (do this when WSL
  can be restarted); PowerShell 7 (nothing in the dotfiles uses `pwsh.exe`).
  Unused WSL distros belong to `~/.claude/todo.kb/2026-11-24-000-WSL-disk-layout.md`.
  Never uninstall the "Alpine Linux" app: the live distro's disk image is
  inside its folder.
- [ ] Optional: deduplicate the Machine PATH (`C:\WINDOWS\*` appears three
  times). Needs admin and affects every process, which is why the script
  leaves it out.
- [x] Android Studio's leftovers are deleted (the user's ruling, 2026-11-29:
  "too stale to use by now"). That's ~3.3 GB:
  - `%LOCALAPPDATA%\Android` (the SDK)
  - `%USERPROFILE%\.gradle`, including its downloaded JDKs
  - both `Google\AndroidStudio2021.2` folders
  - the empty `C:\Program Files\Android`

  The one project, `AndroidStudioProjects\MyApplication`, went to
  `~/trash/2026-11-29-AndroidStudioProjects/` rather than being deleted. It
  looks like the starter template. Fire Toolbox ships its own adb.

  Two observations, unexplained:
  - `cmd.exe /c rmdir /s /q "<path>"` failed with "syntax is incorrect",
    because WSL interop escapes the inner quotes.
  - `rmdir` on `.gradle` twice died with `UtilAcceptVsock: accept4 failed
    110` and deleted nothing, while `cmd.exe /c ver` kept working.
    `powershell -Command 'Remove-Item -Recurse -Force ...'` deleted it on
    the first try.
- [x] Did anything rely on the Windows-side Claude Code? No: the reunify todo
  `2026-11-18-011-claude-on-path-ci-and-defects.md` installs the native
  `claude` in WSL's `~/.local/bin`.

The `windows-forensics` follow-ups from this session are in that repo's
`.claude/todo.md`: uncommitted doc corrections, a broken `kb-check.sh`, a
papercuts schema that fails validation, and the `run-elevated.sh`
simplification.

## Overlap with other entries

- `python-on-path.md` (live in parallel, 2026-11-29) covers which WSL-side
  Python answers `python`. This entry removed only Windows-side Pythons:
  Python Install Manager's pythoncore-3.14, and its `AppData\Local\Python\bin`
  entry on the Windows PATH. The two don't conflict. Both hosts' uv happen to
  be 0.13.10 (Homebrew's in WSL, winget's on Windows).
- `reunify-dotfiles-lineages.md`: `C:\Users\worki` is a dotfiles checkout.
  With Git for Windows uninstalled, WSL git through `/mnt/c` keeps it pulled,
  which is how `011` pulled it. What's lost is the `git.exe status` check of
  how NTFS sees that checkout (the `docs/ideas/never?` problem). Reinstall
  `Git.Git` if that check is needed again.
