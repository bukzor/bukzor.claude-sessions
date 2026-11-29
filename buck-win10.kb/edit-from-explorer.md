---
cwd: /home/bukzor
session:
  uuid: # chronological; append your uuid when picking this entry up
    - 469ad006-635a-458e-b8e4-abf4d73cb7e1
  started: 2026-11-29T10:36:05-06:00
  ended: null # set only when no more sessions are expected (~= about to delete this file) -- not "my conversation ended"
---
# Explorer opens technical files in WSL nvim

Built, applied, and accepted by the user (new Terminal window per file).
Also the first live piece of intent.d, which now lives at `~/.config/intent.d/`.

## Where things are

- `~/.config/intent.d/edit-from-explorer/windows.reg` -- the leg; its header
  explains the three reaches (`*` / offer / default) and the UserChoice
  deletion. Shape and live legs: `~/.config/intent.d/CLAUDE.md`.
- `~/bin/intent.d-apply` -- imports every `windows.reg`, elevated, then
  sends SHCNE_ASSOCCHANGED (via `windows-reg-apply` and its `.ps1`).
- `~/lib/wsl-only/edit-windows-path` (registry-invoked),
  `~/lib/wsl-only/open-with-handlers.ps1` (probe of "Open with").
- Trigger: `~/.claude/must-read.kb/before/writing-to-the-Windows-registry.md`.
- Registry backups (pre-change): `~/trash/2026-11-29-reg-backup/`
  (full HKCU\Software\Classes and FileExts exports).

## Findings (signed: this session)

- UserChoice is hash-guarded against writes, not deletion: deleting it lets
  the HKCU class default win -- no hash forging, sudo, or policy XML.
- Only per-extension registrations are "recommended" (Win11 "Open with"
  submenu); `*\OpenWithProgids` reaches only "Choose another app".
- Windows takes the extension from the last dot (`.gitconfig`, `.tmux.conf`
  is `.conf`); extensionless files get only the `*` reach.
- Bare `wt.exe` obeys windowingBehavior (default: new window); `-w 0
  new-tab` steals focus in the active window.
- Machine: Windows 11 Home build 26300; UCPD running (guards .pdf/http/https
  only).

## Agent-standing

> [!DRAFT] agent-chosen, 2026-11-29, vetoable -- they stand unless vetoed.

- `~/.config/intent.d/CLAUDE.md` and
  `~/.claude/must-read.kb/before/writing-to-the-Windows-registry.md`.
- Extension tiers in `windows.reg` (default vs offer-only), picked from the
  dotfiles present in `C:\Users\worki`.
- Names `edit-from-explorer`, `edit-windows-path`, `windows-reg-apply`, and
  `wsl-only` under the user's `lib/`.

Design questions this session opened live in the ledger as `standing: open`
(ROOT_HOME, MISSION_SCOPE): `grep -rlE '^standing: open' ~/docs/dev/design.kb/`.
