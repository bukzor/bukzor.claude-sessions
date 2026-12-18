---
captured: "2026-12-18"
method: ./2026-12-18-020-recorder-after-guard-install-today-csv-header-rows-cadence-poisoned-dir-guard-task-triggers.sh
---

# Recorder after guard install: today CSV header, rows, cadence; poisoned dir; guard task triggers

```sh
'bash' '-c' 'cd "/mnt/c/Users/worki/AppData/Local/Microsoft/WinGet/Packages/LibreHardwareMonitor.LibreHardwareMonitor_Microsoft.Winget.Source_8wekyb3d8bbwe"; f=LibreHardwareMonitorLog-2026-12-18.csv; echo "header: $(head -c 60 $f)"; echo "lines: $(tr -cd "\n" <$f | wc -c)"; tail -n 4 $f | cut -c1-90; ls -la poisoned/; powershell -Command "(Get-ScheduledTask LibreHardwareMonitor-guard).Triggers | Format-List CimClass,Delay,Repetition,Subscription | Out-String -Width 250; Get-ScheduledTaskInfo LibreHardwareMonitor-guard | Format-List LastRunTime,LastTaskResult,NextRunTime | Out-String; foreach (\$l in \"System\",\"Application\") { \$x=Get-WinEvent -ListLog \$l; \"{0} max={1} MB\" -f \$l,(\$x.MaximumSizeInBytes/1MB) }; icacls C:\\ProgramData\\crash-recorder" </dev/null'
```

```
header: ,/lpc/nct6796dr/0/control/0,/lpc/nct6796dr/0/control/1,/lpc/
lines: 16
12/18/2026 12:32:46,60,60,60,100,100,100,100,1.056,1.6960001,3.3920002,3.40800023,1.832000
12/18/2026 12:32:47,60,60.7843132,60.7843132,100,100,100,100,1.056,1.6960001,3.3920002,3.4
12/18/2026 12:32:48,60,60.7843132,60.7843132,100,100,100,100,1.056,1.6960001,3.3920002,3.4
12/18/2026 12:32:49,60,60.7843132,60.7843132,100,100,100,100,1.056,1.6960001,3.3920002,3.4
total 180
drwxrwxrwx 1 bukzor bukzor   4096 Dec 18 12:32 .
drwxrwxrwx 1 bukzor bukzor   4096 Dec 18 12:32 ..
-rwxrwxrwx 1 bukzor bukzor 183884 Dec 18 12:32 LibreHardwareMonitorLog-2026-12-18-123223.csv
Get-ScheduledTask : No MSFT_ScheduledTask objects found with property 'TaskName' equal to 
'LibreHardwareMonitor-guard'.  Verify the value of the property and retry.
At line:1 char:2
+ (Get-ScheduledTask LibreHardwareMonitor-guard).Triggers | Format-List ...
+  ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    + CategoryInfo          : ObjectNotFound: (LibreHardwareMonitor-guard:String) [Get-ScheduledTask], CimJobException
    + FullyQualifiedErrorId : CmdletizationQuery_NotFound_TaskName,Get-ScheduledTask
 

Get-ScheduledTaskInfo : Access is denied.
At line:1 char:135
+ ...  -Width 250; Get-ScheduledTaskInfo LibreHardwareMonitor-guard | Forma ...
+                  ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    + CategoryInfo          : PermissionDenied: (PS_ScheduledTask:Root/Microsoft/...S_ScheduledTask) [Get-ScheduledTas 
   kInfo], CimException
    + FullyQualifiedErrorId : HRESULT 0x80070005,Get-ScheduledTaskInfo
 

System max=256 MB
Application max=128 MB
C:\ProgramData\crash-recorder BUILTIN\Users:(OI)(CI)(RX)
                              BUILTIN\Administrators:(OI)(CI)(F)
                              NT AUTHORITY\SYSTEM:(OI)(CI)(F)

Successfully processed 1 files; Failed processing 0 files
```
