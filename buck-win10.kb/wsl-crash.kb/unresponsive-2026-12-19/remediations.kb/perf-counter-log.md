---
status: done
requires-sudo: true
---
# A continuous 1 s performance-counter log, circular, flushed every 5 s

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
