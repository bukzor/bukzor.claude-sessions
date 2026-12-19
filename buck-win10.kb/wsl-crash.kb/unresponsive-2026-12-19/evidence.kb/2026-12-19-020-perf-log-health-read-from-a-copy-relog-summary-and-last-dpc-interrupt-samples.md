---
captured: "2026-12-19"
method: ./2026-12-19-020-perf-log-health-read-from-a-copy-relog-summary-and-last-dpc-interrupt-samples.sh
---

# Perf log health, read from a copy: relog summary and last DPC/interrupt samples

```sh
'timeout' '120' 'powershell' '-Command' 'relog '\''\\wsl.localhost\Alpine\home\bukzor\trash\perfcopy\perf_000001.blg'\'' -q | Select-String -Pattern '\''Begin|End|Samples'\''; Import-Counter '\''\\wsl.localhost\Alpine\home\bukzor\trash\perfcopy\perf_000001.blg'\'' -Counter '\''\\*\Processor(_Total)\% DPC Time'\'','\''\\*\Processor(_Total)\% Interrupt Time'\'' | Select-Object -Last 3 | ForEach-Object { '\''{0:HH:mm:ss} {1}'\'' -f $_.Timestamp, (($_.CounterSamples | ForEach-Object { '\''{0:N2}'\'' -f $_.CookedValue }) -join '\'' '\'') }; (Import-Counter '\''\\wsl.localhost\Alpine\home\bukzor\trash\perfcopy\perf_000001.blg'\'' -ListSet * | ForEach-Object { $_.CounterSetName + '\'' '\'' + $_.PathsWithInstances.Count })'
```

Exited 1.

```
Import-Counter : Unable to read counter information and data from input binary log files.
At line:1 char:124
+ ... d|Samples'; Import-Counter '\\wsl.localhost\Alpine\home\bukzor\trash\ ...
+                 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    + CategoryInfo          : InvalidResult: (:) [Import-Counter], Exception
    + FullyQualifiedErrorId : CounterApiError,Microsoft.PowerShell.Commands.ImportCounterCommand
 
Import-Counter : Unable to read counter information and data from input binary log files.
At line:1 char:124
+ ... d|Samples'; Import-Counter '\\wsl.localhost\Alpine\home\bukzor\trash\ ...
+                 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    + CategoryInfo          : InvalidResult: (:) [Import-Counter], Exception
    + FullyQualifiedErrorId : CounterApiError,Microsoft.PowerShell.Commands.ImportCounterCommand
 
Import-Counter : Unable to read counter information and data from input binary log files.
At line:1 char:455
+ ... in ' ') }; (Import-Counter '\\wsl.localhost\Alpine\home\bukzor\trash\ ...
+                 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    + CategoryInfo          : InvalidResult: (:) [Import-Counter], Exception
    + FullyQualifiedErrorId : CounterApiError,Microsoft.PowerShell.Commands.ImportCounterCommand
 
```
