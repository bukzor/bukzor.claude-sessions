---
captured: "2026-12-19"
method: ./2026-12-19-023-perf-rotating-bin-ps1-run-output-saved-by-tee-at-20-50-the-script-ran-elevated-so-the-output-is-reproduced-from-the-saved-copy.sh
---

# perf-rotating-bin.ps1 run output (saved by tee at 20:50; the script ran elevated, so the output is reproduced from the saved copy)

```sh
'cat' '/home/bukzor/trash/perf-rotating-bin.out'
```

```
The command completed successfully.
The command completed successfully.

Name:                 crash-recorder-perf
Status:               Running
Root Path:            C:\ProgramData\crash-recorder\
Segment:              On
Schedules:            On
Segment Max Duration: 3600 second(s)
Segment Max Size:     512 MB
Run as:               SYSTEM

Name:                 crash-recorder-perf\crash-recorder-perf
Type:                 Counter
Output Location:      C:\ProgramData\crash-recorder\perf_000001.blg
Append:               Off
Circular:             Off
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

Name                               Length LastWriteTime         
----                               ------ -------------         
lhm-guard.log                          94 12/18/2026 12:35:02 PM
lhm-guard.ps1                        3426 12/19/2026 5:28:14 PM 
perf-circular-20261219-2050.blg 536870912 12/19/2026 8:50:00 PM 
perf_000001.blg                         0 12/19/2026 8:50:03 PM 



2026-12-18T12:32:25-06:00 healed: not running
2026-12-18T12:35:02-06:00 healed: not running
```
