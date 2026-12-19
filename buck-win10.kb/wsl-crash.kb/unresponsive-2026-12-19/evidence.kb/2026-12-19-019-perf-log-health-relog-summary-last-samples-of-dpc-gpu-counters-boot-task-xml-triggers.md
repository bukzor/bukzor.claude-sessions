---
captured: "2026-12-19"
method: ./2026-12-19-019-perf-log-health-relog-summary-last-samples-of-dpc-gpu-counters-boot-task-xml-triggers.sh
---

# Perf log health: relog summary, last samples of DPC/GPU counters, boot-task XML triggers

```sh
'timeout' '120' 'powershell' '-Command' 'relog C:\ProgramData\crash-recorder\perf_000001.blg -q | Select-String -Pattern "Begin|End|Samples|Counters" ; $c = Import-Counter C:\ProgramData\crash-recorder\perf_000001.blg -Counter "\\*\Processor(_Total)\% DPC Time","\\*\Processor(_Total)\% Interrupt Time" -ErrorAction SilentlyContinue | Select-Object -Last 3; $c | ForEach-Object { "{0:HH:mm:ss} {1}" -f $_.Timestamp, (($_.CounterSamples | ForEach-Object { "{0}={1:N2}" -f ($_.Path -replace ".*\\\\",""),$_.CookedValue }) -join " ") }; (Import-Counter C:\ProgramData\crash-recorder\perf_000001.blg -ListSet * | Where-Object CounterSetName -eq "GPU Engine").PathsWithInstances.Count; schtasks /query /tn crash-recorder-perf /xml | Select-String -Pattern "Trigger|Boot|Exec|Command|Arguments"'
```

Exited 1.

```
Import-Counter : Unable to read counter information and data from input binary log files.
At line:1 char:495
+ ... in " ") }; (Import-Counter C:\ProgramData\crash-recorder\perf_000001. ...
+                 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    + CategoryInfo          : InvalidResult: (:) [Import-Counter], Exception
    + FullyQualifiedErrorId : CounterApiError,Microsoft.PowerShell.Commands.ImportCounterCommand
 
ERROR: Access is denied.
```
