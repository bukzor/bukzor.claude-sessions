---
captured: "2026-12-19"
method: ./2026-12-19-018-elevated-retry-perf-counter-log-without-ft.sh
---

# Elevated retry: perf-counter log without -ft

```sh
'powershell' '/home/bukzor/tmp/boot=1797705555/2026-12-19/claude-1000/s/493072720442/scratchpad/perf.ps1'
```

```
=== perf counter log
The command completed successfully.
The command completed successfully.

Name:                 crash-recorder-perf
Status:               Running
Root Path:            C:\ProgramData\crash-recorder\
Segment:              Off
Schedules:            On
Segment Max Size:     512 MB
Run as:               SYSTEM

Name:                 crash-recorder-perf\crash-recorder-perf
Type:                 Counter
Output Location:      C:\ProgramData\crash-recorder\perf_000001.blg
Append:               Off
Circular:             On
Overwrite:            Off
Sample Interval:      1 second(s)

Counters:
  \Processor(*)\% DPC Time
  \Processor(*)\% Interrupt Time
  \Processor(*)\% Processor Time
  \Processor(*)\DPCs Queued/sec
  \System\Processor Queue Length
  \System\Context Switches/sec
  \GPU Engine(*)\Utilization Percentage
  \GPU Adapter Memory(*)\Dedicated Usage
  \PhysicalDisk(*)\Avg. Disk sec/Transfer
  \PhysicalDisk(*)\Current Disk Queue Length
  \Memory\Available MBytes
  \Memory\Pages/sec

The command completed successfully.
```
