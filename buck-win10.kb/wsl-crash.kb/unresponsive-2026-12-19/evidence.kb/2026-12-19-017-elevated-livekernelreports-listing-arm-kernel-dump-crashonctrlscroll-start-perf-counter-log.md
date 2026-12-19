---
captured: "2026-12-19"
method: ./2026-12-19-017-elevated-livekernelreports-listing-arm-kernel-dump-crashonctrlscroll-start-perf-counter-log.sh
---

# Elevated: LiveKernelReports listing; arm kernel dump + CrashOnCtrlScroll; start perf-counter log

```sh
'powershell' 'remediations.kb/install-diagnostics.ps1'
```

```
=== LiveKernelReports

FullName                                                         Length LastWriteTime         
--------                                                         ------ -------------         
C:\Windows\LiveKernelReports\WATCHDOG                                   11/24/2026 1:38:40 PM 
C:\Windows\LiveKernelReports\WHEA                                       12/18/2026 12:12:58 PM
C:\Windows\LiveKernelReports\WATCHDOG\WATCHDOG-20261118-1921.dmp 413137 11/18/2026 7:21:27 PM 
C:\Windows\LiveKernelReports\WATCHDOG\WATCHDOG-20261118-1933.dmp 323303 11/18/2026 7:33:08 PM 
C:\Windows\LiveKernelReports\WHEA\WHEA-20261207-2042.dmp         262144 12/7/2026 8:42:26 PM  
C:\Windows\LiveKernelReports\WHEA\WHEA-20261218-1212.dmp         262144 12/18/2026 12:12:49 PM



=== CrashControl before
3
=== after

CrashDumpEnabled
----------------
               2




CrashOnCtrlScroll
-----------------
                1



=== perf counter log
Arguments 'counter' and 'ft' are mutually exclusive.
Arguments 'si' and 'ft' are mutually exclusive.
Arguments 'c' and 'ft' are mutually exclusive.
Argument 'ft' is not allowed with the other arguments specified.

Error:
The parameter is incorrect.

Error:
Data Collector Set was not found.

Error:
Data Collector Set was not found.
```
