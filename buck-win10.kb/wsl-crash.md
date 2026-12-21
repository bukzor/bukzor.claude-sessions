---
cwd: /home/bukzor
session:
  uuid:
    - dd641fbf-d06c-4b5f-a11e-7acfccfa9e7f
    - 913f3b81-09cd-4d38-8165-5ad00272f5ab
    - 1ee462d9-e2e4-4ec6-85d4-26cdbd2aa531
    - 157b177d-0b0a-433d-8467-df0dbbd94683
    - 7dfb3517-de31-4a98-b640-7e31536f7022
  started: 2026-12-08T02:59:37+00:00
  ended: null
---
# WSL Crash

The user reported a crash around 20:40 CST on 2026-12-07 and asked for its
cause. WSL had just rebooted (boot 20:59:03 CST). The first turn of this
session failed with ECONNREFUSED until 21:27, so the work began at 22:20.

## Addenda

- Incident kb: ~/claude/pc-forensics/incidents.kb/2026-12-07-fatal-mce-resets/ (moved 2026-12-21)
- 2026-12-18: recurrence at 12:12 CST, investigated by session 913f3b81, in the
  same incident kb (timeline.kb/2026-12-18-*).
- 2026-12-18 dotfiles: monit now runs on buck-win10 too (runit service
  `~/.config/runit/buck-win10/monit`). Its config is split into per-host
  `<hostname>.monitrc` files plus check directories named for what makes them
  apply; `wsl.d/crash-recorder.conf` alarms when the LHM recorder is blind.
- 2026-12-19: a different failure, a ~9 min near-total unresponsiveness with a
  forced power-off at ~12:38 CST, investigated by session 1ee462d9 in its own
  incident kb, ~/claude/pc-forensics/incidents.kb/2026-12-19-unresponsive-stall/ (moved 2026-12-21). There was no MCE; a
  GPU-driver hang is leading. The kb also holds a diagnostics plan
  (dump-on-hang, perf counters).
- 2026-12-21: recurrence at 01:29 CST (bank 5 + 22, Abyssal Lapidary), the
  first with sensor data, filed in the 12-07 incident kb
  (timeline.kb/2026-12-21-*, findings.kb/crash-at-low-steady-load.md). The
  diagnostics gate is met; the next step is the user's choice of setting
  (todo.kb/choose-next-knob.md).
- 2026-12-21 02:10: data collection built (dotfiles, uncommitted until
  session end): `~/lib/wsl-only/crash-recorder/` harvests each unexpected
  reboot and archives the WHEA channel (fatal MCEs back to 2026-03-24),
  power events, Steam's game log and per-boot settings into
  `C:\Users\worki\AppData\Local\crash-recorder\`; readers `crash-index`,
  `crash-mca-decode`, `crash-exposure`; monit check `crash-harvest`.
  Pending: the SYSTEM task install (one UAC prompt,
  ~/claude/pc-forensics/incidents.kb/2026-12-07-fatal-mce-resets/todo.kb/install-crash-harvester.md).
- 2026-12-21: the user chose the BIOS update as the next change; planned as
  its own session, bios-update.md (same directory).
- 2026-12-21: re-homed copies, cwd ~/claude/pc-forensics: dd641fbf as
  181b24b7, 913f3b81 as d39de58c, 1ee462d9 as 68a409fd, and 157b177d as
  fe0a7948 (a snapshot at 13:57 CST; that session was still running). The
  crash-recorder code now lives in ~/claude/pc-forensics/packages/.
