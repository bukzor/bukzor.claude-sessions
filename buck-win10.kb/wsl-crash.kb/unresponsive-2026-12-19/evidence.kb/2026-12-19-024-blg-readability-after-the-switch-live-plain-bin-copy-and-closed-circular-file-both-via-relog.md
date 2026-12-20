---
captured: "2026-12-19"
method: ./2026-12-19-024-blg-readability-after-the-switch-live-plain-bin-copy-and-closed-circular-file-both-via-relog.sh
---

# BLG readability after the switch: live plain-bin copy and closed circular file, both via relog

```sh
'bash' '-c' 'cd ~/trash && powershell ./perf-verify.ps1 </dev/null; stat -c "%s %y %n" /mnt/c/ProgramData/crash-recorder/perf*.blg'
```

```

Name                               Length LastWriteTime        
----                               ------ -------------        
perf-circular-20261219-2050.blg 536870912 12/19/2026 8:50:00 PM
perf_000001.blg                   4849664 12/19/2026 8:50:51 PM


== live
File(s):
     C:\Users\worki\AppData\Local\Temp\perfcheck\live.blg (Binary)

Begin:    12/19/2026 20:50:03
End:      12/19/2026 20:51:21
Samples:  79

The command completed successfully.
== circ
File(s):
     C:\Users\worki\AppData\Local\Temp\perfcheck\circ.blg (Binary)

Begin:    12/19/2026 19:10:49
End:      12/19/2026 20:50:00
Samples:  5952

The command completed successfully.
536870912 2026-12-19 20:50:00.784839600 -0600 /mnt/c/ProgramData/crash-recorder/perf-circular-20261219-2050.blg
8126464 2026-12-19 20:51:24.853915200 -0600 /mnt/c/ProgramData/crash-recorder/perf_000001.blg
```
