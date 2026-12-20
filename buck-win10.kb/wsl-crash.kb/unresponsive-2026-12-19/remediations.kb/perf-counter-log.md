---
status: done
requires-sudo: true
---
# A continuous 1 s performance-counter log, in hourly plain-bin files

> [!DRAFT] 2026-12-19, 1ee462d9, vetoable: the counter set, the 1 s
> interval, and the 512 MB cap are agent choices.

**Why:** LHM records sensors, not scheduler or GPU-scheduler state. These
built-in counters tell the remaining candidates apart without needing a dump:
a DPC/interrupt storm shows as per-CPU `% DPC Time`/`% Interrupt Time`; a
stuck GPU engine as `GPU Engine` utilization pinned or the counter itself
going silent; storage as `Avg. Disk sec/Transfer`.

```
logman create counter crash-recorder-perf -si 1 -f bincirc -max 512 -ft 00:00:05 ^
  -o C:\ProgramData\crash-recorder\perf ^
  -c "\Processor(*)\% DPC Time" "\Processor(*)\% Interrupt Time" ^
     "\Processor(*)\% Processor Time" "\Processor(*)\DPCs Queued/sec" ^
     "\System\Processor Queue Length" "\System\Context Switches/sec" ^
     "\GPU Engine(*)\Utilization Percentage" "\GPU Adapter Memory(*)\Dedicated Usage" ^
     "\PhysicalDisk(*)\Avg. Disk sec/Transfer" "\PhysicalDisk(*)\Current Disk Queue Length" ^
     "\Memory\Available MBytes" "\Memory\Pages/sec"
```

Start it at boot, from the same SYSTEM task pattern as lhm-guard. Have the
guard restart it if it stops, and let the monit check alarm on a stale .blg.
`GPU Engine(*)` has one instance per process and engine, so check the size
after a day. Read it after an incident with `relog perf.blg -f csv -b ... -e ...`.

**Installed 2026-12-19** without `-ft`, which is invalid for counter sets (the first
attempt failed, evidence 017), so BLG flushing is at logman's default. It is
running as SYSTEM; the boot task `crash-recorder-perf` runs `logman start`
(../evidence.kb/2026-12-19-018-elevated-retry-perf-counter-log-without-ft.md).
Not yet done: the guard/monit staleness check on the .blg, the size check after
a day, and confirming it restarts after a reboot.

**2026-12-19 evening, verified and found wanting:** it really runs at about 90 KB/s
(the GPU Engine(*) per-process instances dominate), so 512 MB holds about 1.6 h.
But a copy of the open circular file is unreadable
(../findings.kb/circular-blg-unreadable-while-open.md). Prepared but **not yet
run** (it needs UAC): ./perf-rotating-bin.ps1. It switches to hourly plain BIN
files (`-f bin -max 512 -cnf 01:00:00`) and falls back to the circular config
if that create fails. It also deploys the extended lhm-guard, which restarts
the collector if stopped and keeps the newest 6 files (about 2 GB, about 6 h).
WSL side, done: the health probe `~/.local/share/health/perf-recorder` and the
monit check `perf-recorder` (wsl.d/crash-recorder.conf) alarm after 2 min of
no writes.

**2026-12-19 20:50, switched:** ./perf-rotating-bin.ps1 ran
(evidence.kb/2026-12-19-023-perf-rotating-bin-ps1-run-output-saved-by-tee-at-20-50-the-script-ran-elevated-so-the-output-is-reproduced-from-the-saved-copy.md). The primary create succeeded, so the circular
fallback wasn't used. The old 512 MB circle was kept as
C:\ProgramData\crash-recorder\perf-circular-20261219-2050.blg (19:10 to 20:50).
Gotcha: while the log is open, PowerShell/Explorer show its size and mtime as of
when it opened. WSL `stat` (and so the perf-recorder probe) sees the real
growth.
