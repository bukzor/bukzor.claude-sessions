---
cwd: /home/bukzor
session:
  uuid: # chronological; append your uuid when picking this entry up
    - b3f648d2-a557-4030-afe1-45e198ba4d68
  started: 2026-11-29T12:03:02-06:00
  ended: null # set only when no more sessions are expected (~= about to delete this file) -- not "my conversation ended"
---
# Windows keybinds: Right-Ctrl stopped acting as Win

The Desktop `scancode.reg` (CapsLock/LWin -> LShift, RCtrl -> Win) was
still applied, byte for byte. A low-level keyboard hook showed CapsLock and
LWin arriving as Shift (map live) and Right-Ctrl arriving as nothing, with
or without F-keys: the keyboard (USB `1C4F:5C44`) no longer sends it --
dead switch, or firmware. Fn+Esc held just repeats Escape (no reset there).

Fix, by the user's rulings: Left-Win -> Left-Ctrl (the key meant on a
mis-hit), Menu -> Win added, RCtrl -> Win kept, CapsLock -> Shift kept.
Now the `windows-keybinds` intent; applied 2026-11-29, **reboot pending**.

## Where things are

- `~/.config/intent.d/windows-keybinds/windows.reg` -- the Scancode Map,
  decoded in its header.
- `~/bin/intent.d-apply` -- the tree's applier (today: every `windows.reg`).
- `~/bin/wsl-only/windows-reg-apply FILE...` -> `~/lib/wsl-only/windows-reg-apply.ps1`
  (always elevated; aborts if elevated as a non-desktop account).
  Design: `~/docs/dev/design.kb/intent-d.kb/components.kb/registry-apply.md` (REG_APPLY).
- `~/lib/wsl-only/key-events.ps1 [SECONDS]` -- logs keys as Windows delivers
  them (post-Scancode-Map, pre-app).
- Backup of the prior value: `~/trash/2026-11-29-keyboard-layout.before.reg`.

## Open

- [ ] After reboot: verify with `key-events.ps1`, then delete the Desktop
      `scancode.reg` (tracked in `~/.claude/todo.md`).

## Findings (signed: this session)

- Claude Code's `!` prefix gives the command no stdin: interactive key
  tests must run in the user's own terminal, with output pasted back.
- sudo.exe here is inline mode (`Sudo\Enabled=3`) and `worki` is a
  split-token admin, so elevated HKCU writes land in `worki`'s hive
  (verified after the run).
- Unelevated `reg import` of an HKLM leg fails loudly
  (`Error accessing the registry`, exit 1) -- no virtualization.

## Agent-standing

> [!DRAFT] agent-chosen, 2026-11-29, vetoable -- they stand unless vetoed.

- Names `intent.d-apply` (in `~/bin/`, not `wsl-only/`), `key-events.ps1`.
- REG_APPLY's wording (the rulings it records are the user's, quoted).
- `intent.d/CLAUDE.md`'s shared-key exception to delete-then-recreate.
