# Monitoring in place (as of 2026-12-19 17:35)

- **Inherited:** LHM at 1 s, lhm-guard every 5 min and on resume, System 256 MB
  and Application 128 MB event logs
  (../../wsl-crash-2026-12-07/environment.kb/monitoring.md).
- **Dump on hang:** CrashDumpEnabled=2 (kernel), and kbdhid CrashOnCtrlScroll=1
  from the next boot. Right Ctrl + Scroll Lock x2 at a freeze writes
  C:\Windows\MEMORY.DMP (../remediations.kb/manual-dump-on-hang.md).
- **Perf counters:** `crash-recorder-perf` (SYSTEM), 1 s, writing
  C:\ProgramData\crash-recorder\perf_*.blg and restarted at boot by the task of
  the same name. It is still **circular, and probably unreadable after a hard
  reset** until ../todo.kb/run-perf-rotating-bin.md is done.
- **WSL alarms (monit, toast via health/notify):** lhm-recorder (6 min) and
  perf-recorder (2 min). monit had been dead from the 12:39 boot until 17:27
  (../findings.kb/monit-dead-since-boot.md). The fix is in the runit `run` script.

After the next freeze, read: MEMORY.DMP if the chord was used; the perf .blg
around the stall (`relog perf_NNNNNN.blg -f csv -b ... -e ...`); the LHM CSV
gaps (the method of ../evidence.kb/2026-12-19-008-*.sh with the date changed);
and the sweep across every event log (the method of ../evidence.kb/2026-12-19-007-*.sh).
