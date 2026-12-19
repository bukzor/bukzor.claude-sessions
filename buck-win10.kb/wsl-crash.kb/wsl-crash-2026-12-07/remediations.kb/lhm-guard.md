---
status: done
requires-sudo: true
---
# Guard the LHM crash recorder, and alarm when it is blind

**Why:** LHM 0.9.6 re-detects all hardware on resume (`Computer.Reset()`),
and its logger, racing that reset, writes the day's CSV header with zero
sensors. The file then stays blind for the rest of the day
(../findings.kb/lhm-recorder-blind-after-resume.md).

> [!DRAFT] 2026-12-18, 913f3b81, vetoable: the parameters are agent choices --
> 1 s logging (~120 MB/day), 60-day CSV retention, 90 s staleness, 5 min guard
> period, 30 s post-resume delay, 6 min alarm threshold, System 256 MB /
> Application 128 MB event logs. The user asked for "any/all actions to ensure
> useful diagnostics"; the numbers were not ruled on.

**Installed 2026-12-18 by ./crash-recorder-lhm.ps1 (one UAC prompt):**

- Task `LibreHardwareMonitor-guard`, running as SYSTEM with no window. It
  runs ./lhm-guard.ps1 every 5 min and 30 s after each resume (event
  Power-Troubleshooter 1). The installed copy is
  `C:\ProgramData\crash-recorder\lhm-guard.ps1`; its directory is writable
  only by SYSTEM and Administrators, since SYSTEM runs it. If LHM is dead,
  its CSV is stale (over 90 s), or today's CSV is poisoned, the guard kills
  LHM, moves the poisoned file to `poisoned\` beside the exe, and restarts
  the logon task. It logs each heal to `C:\ProgramData\crash-recorder\lhm-guard.log`.
  It also prunes CSVs older than 60 days.
- The LHM logging interval went from 10 s to 1 s (about 120 MB/day).
- The System event log max went from 20 MB to 256 MB, and Application from
  20 MB to 128 MB. Both were full, and the 08-01 WHEA event had already
  rotated out.
- In WSL, monit's `lhm-recorder` check
  (~/.config/monit/wsl.d/crash-recorder.conf, ~/.local/share/health/lhm-recorder)
  raises a Windows toast if the newest CSV stays stale or sensor-less for 6 min.

**Verified 2026-12-18:** the first run healed today's poisoned file. The new
header has sensor columns and rows arrive at 1 s
(../evidence.kb/2026-12-18-020-recorder-after-guard-install-today-csv-header-rows-cadence-poisoned-dir-guard-task-triggers.md).
LHM killed at 12:33:05 was restarted by the periodic trigger at 12:35:02.
**Not yet verified:** the resume trigger on a real overnight sleep (../todo.kb/fix-lhm-recorder.md).

**Retire** once an LHM release containing upstream PR #2586 is installed.
Revert: `Unregister-ScheduledTask LibreHardwareMonitor-guard`, and delete
`C:\ProgramData\crash-recorder`.

**2026-12-19:** ./lhm-guard.ps1 gained a perf-recorder section that restarts
`crash-recorder-perf` and prunes old .blg files
(../../unresponsive-2026-12-19/remediations.kb/perf-counter-log.md). **The
installed copy is still the old one** until
../../unresponsive-2026-12-19/remediations.kb/perf-rotating-bin.ps1 is run.
