# Monitoring in place (as of 2026-12-20 14:20)

- **Inherited:** LHM at 1 s, lhm-guard every 5 min and on resume, System 256 MB
  and Application 128 MB event logs
  (../../wsl-crash-2026-12-07/environment.kb/monitoring.md).
- **Dump on hang:** CrashDumpEnabled=2 (kernel), and kbdhid CrashOnCtrlScroll=1
  from the next boot. Right Ctrl + Scroll Lock x2 at a freeze writes
  C:\Windows\MEMORY.DMP (../remediations.kb/manual-dump-on-hang.md).
- **Perf counters:** `crash-recorder-perf` (SYSTEM), 1 s, hourly plain-bin
  files C:\ProgramData\crash-recorder\perf_NNNNNN.blg (up to 512 MB each,
  about 330 MB/h), restarted at boot by the task of the same name. lhm-guard
  restarts it if it stops and keeps the newest 6 files. Copy an open file to
  %TEMP% before running relog on it. PowerShell shows an open file's size and
  mtime as of when it opened; WSL `stat` shows the real ones.
- **WSL alarms (monit, toast via health/notify):** lhm-recorder (6 min) and
  perf-recorder (2 min). monit had been dead from the 12:39 boot until 17:27
  (../findings.kb/monit-dead-since-boot.md). The fix is in the runit `run` script.

Spot-checked 2026-12-20 14:20 after an S3 sleep (23:50 to 14:12): perf rolled
hourly (perf_000001..4); on resume lhm-guard healed a poisoned LHM header
(14:13:32), and today's CSV has had no gap over 2 s through a game launch;
monit and both probes are OK; no WHEA, TDR or error events overnight. Not yet
rebooted since 2026-12-19 12:38:59, so the dump chord is still unarmed.

After the next freeze, read: MEMORY.DMP if the chord was used; the perf .blg
around the stall (`relog perf_NNNNNN.blg -f csv -b ... -e ...`); the LHM CSV
gaps (the method of ../evidence.kb/2026-12-19-008-*.sh with the date changed);
and the sweep across every event log (the method of ../evidence.kb/2026-12-19-007-*.sh).
