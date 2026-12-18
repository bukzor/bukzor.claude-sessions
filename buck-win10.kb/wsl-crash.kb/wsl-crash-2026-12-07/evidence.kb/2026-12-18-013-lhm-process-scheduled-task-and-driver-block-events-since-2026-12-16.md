---
captured: "2026-12-18"
method: ./2026-12-18-013-lhm-process-scheduled-task-and-driver-block-events-since-2026-12-16.sh
---

# LHM process, scheduled task, and driver-block events since 2026-12-16

```sh
'powershell' '-Command' 'Get-CimInstance Win32_Process -Filter "Name=LibreHardwareMonitor.exe" | Select-Object ProcessId,CreationDate,CommandLine | Format-List | Out-String -Width 200; Get-ScheduledTask -TaskName LibreHardwareMonitor | Select-Object TaskName,State,@{n="RunLevel";e={$_.Principal.RunLevel}} | Format-List | Out-String; Get-ScheduledTaskInfo -TaskName LibreHardwareMonitor | Format-List LastRunTime,LastTaskResult | Out-String; Get-WinEvent -FilterHashtable @{LogName="Microsoft-Windows-CodeIntegrity/Operational"; StartTime=[datetime]"2026-12-16T00:00:00"} -ErrorAction SilentlyContinue | Where-Object { $_.Message -match "WinRing|PawnIO|LibreHardware|\.sys" } | Select-Object -First 20 | ForEach-Object { "{0:yyyy-MM-dd HH:mm:ss} CI {1} | {2}" -f $_.TimeCreated,$_.Id,(($_.Message -split "`n")[0]) }; Get-WinEvent -FilterHashtable @{LogName="Microsoft-Windows-Windows Defender/Operational"; StartTime=[datetime]"2026-12-16T00:00:00"} -ErrorAction SilentlyContinue | Where-Object { $_.Id -in 1116,1117,1006,1007,5007 } | Select-Object -First 20 | ForEach-Object { "{0:yyyy-MM-dd HH:mm:ss} Defender {1} | {2}" -f $_.TimeCreated,$_.Id,(($_.Message -split "`n")[0..6] -join " / ") }; Get-Service | Where-Object { $_.Name -match "WinRing|PawnIO|R0Libre|LibreHardware" } | Format-Table -AutoSize | Out-String'
```

```
Get-CimInstance : Invalid query 
At line:1 char:1
+ Get-CimInstance Win32_Process -Filter "Name=LibreHardwareMonitor.exe" ...
+ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    + CategoryInfo          : InvalidArgument: (:) [Get-CimInstance], CimException
    + FullyQualifiedErrorId : HRESULT 0x80041017,Microsoft.Management.Infrastructure.CimCmdlets.GetCimInstanceCommand
 



TaskName : LibreHardwareMonitor
State    : Running
RunLevel : Highest






LastRunTime    : 12/18/2026 12:12:54 PM
LastTaskResult : 267009




2026-12-18 12:13:52 Defender 5007 | Microsoft Defender Antivirus Configuration has changed. If this is an unexpected event you should review the settings as this may be the result of malware. /  	Old value: HKLM\SOFTWARE\Microsoft\Windows Defender\ServiceStartStates = 0x1 /  	New value: Default\ServiceStartStates = 0x0
2026-12-18 12:13:00 Defender 5007 | Microsoft Defender Antivirus Configuration has changed. If this is an unexpected event you should review the settings as this may be the result of malware. /  	Old value: HKLM\SOFTWARE\Microsoft\Windows Defender\Diagnostics\InitializingComponentProgress = LoadingEngine /  	New value: HKLM\SOFTWARE\Microsoft\Windows Defender\Diagnostics\InitializingComponentProgress = ServiceStartedSuccessfully
2026-12-18 12:13:00 Defender 5007 | Microsoft Defender Antivirus Configuration has changed. If this is an unexpected event you should review the settings as this may be the result of malware. /  	Old value: Default\ProductAppDataPath = C:\ProgramData\Microsoft\Windows Defender /  	New value: HKLM\SOFTWARE\Microsoft\Windows Defender\ProductAppDataPath = C:\ProgramData\Microsoft\Windows Defender
2026-12-18 12:12:56 Defender 5007 | Microsoft Defender Antivirus Configuration has changed. If this is an unexpected event you should review the settings as this may be the result of malware. /  	Old value: HKLM\SOFTWARE\Microsoft\Windows Defender\Diagnostics\InitializingComponentProgress = InitNriAgent /  	New value: HKLM\SOFTWARE\Microsoft\Windows Defender\Diagnostics\InitializingComponentProgress = LoadingEngine
2026-12-18 12:12:52 Defender 5007 | Microsoft Defender Antivirus Configuration has changed. If this is an unexpected event you should review the settings as this may be the result of malware. /  	Old value: HKLM\SOFTWARE\Microsoft\Windows Defender\Diagnostics\InitializingComponentProgress = InitializeMiscConfigLibrary /  	New value: HKLM\SOFTWARE\Microsoft\Windows Defender\Diagnostics\InitializingComponentProgress = InitNriAgent
2026-12-18 12:12:52 Defender 5007 | Microsoft Defender Antivirus Configuration has changed. If this is an unexpected event you should review the settings as this may be the result of malware. /  	Old value: Default\ServiceStartStates = 0x0 /  	New value: HKLM\SOFTWARE\Microsoft\Windows Defender\ServiceStartStates = 0x1
2026-12-18 08:39:41 Defender 5007 | Microsoft Defender Antivirus Configuration has changed. If this is an unexpected event you should review the settings as this may be the result of malware. /  	Old value: HKLM\SOFTWARE\Microsoft\Windows Defender\CoreService\WdConfigHash = 0x4D2468E6 /  	New value: HKLM\SOFTWARE\Microsoft\Windows Defender\CoreService\WdConfigHash = 0x7EA98445
2026-12-18 08:24:14 Defender 5007 | Microsoft Defender Antivirus Configuration has changed. If this is an unexpected event you should review the settings as this may be the result of malware. /  	Old value: HKLM\SOFTWARE\Microsoft\Windows Defender\UX Configuration\ToastOrSsoTrigger = 0x1 /  	New value: HKLM\SOFTWARE\Microsoft\Windows Defender\UX Configuration\ToastOrSsoTrigger = 0x0
2026-12-17 19:09:45 Defender 5007 | Microsoft Defender Antivirus Configuration has changed. If this is an unexpected event you should review the settings as this may be the result of malware. /  	Old value: HKLM\SOFTWARE\Microsoft\Windows Defender\Features\Controls\203 = 0x1 /  	New value: 
2026-12-17 19:09:45 Defender 5007 | Microsoft Defender Antivirus Configuration has changed. If this is an unexpected event you should review the settings as this may be the result of malware. /  	Old value: HKLM\SOFTWARE\Microsoft\Windows Defender\Features\Controls\277 = 0x1 /  	New value: 
2026-12-17 19:09:45 Defender 5007 | Microsoft Defender Antivirus Configuration has changed. If this is an unexpected event you should review the settings as this may be the result of malware. /  	Old value: HKLM\SOFTWARE\Microsoft\Windows Defender\Features\Controls\381 = 0x1 /  	New value: 
2026-12-17 19:09:45 Defender 5007 | Microsoft Defender Antivirus Configuration has changed. If this is an unexpected event you should review the settings as this may be the result of malware. /  	Old value: HKLM\SOFTWARE\Microsoft\Windows Defender\CoreService\WdConfigHash = 0xE0977F35 /  	New value: HKLM\SOFTWARE\Microsoft\Windows Defender\CoreService\WdConfigHash = 0x4D2468E6
2026-12-17 18:59:36 Defender 5007 | Microsoft Defender Antivirus Configuration has changed. If this is an unexpected event you should review the settings as this may be the result of malware. /  	Old value: HKLM\SOFTWARE\Microsoft\Windows Defender\UX Configuration\ToastOrSsoTrigger = 0x0 /  	New value: HKLM\SOFTWARE\Microsoft\Windows Defender\UX Configuration\ToastOrSsoTrigger = 0x1
2026-12-17 18:59:33 Defender 5007 | Microsoft Defender Antivirus Configuration has changed. If this is an unexpected event you should review the settings as this may be the result of malware. /  	Old value: HKLM\SOFTWARE\Microsoft\Windows Defender\SpyNet\LastMAPSFailureTimeString = 2026-12-05T00:26:03Z /  	New value: HKLM\SOFTWARE\Microsoft\Windows Defender\SpyNet\LastMAPSFailureTimeString = 2026-12-18T00:59:32Z
2026-12-16 17:54:59 Defender 5007 | Microsoft Defender Antivirus Configuration has changed. If this is an unexpected event you should review the settings as this may be the result of malware. /  	Old value: HKLM\SOFTWARE\Microsoft\Windows Defender\ServiceStartStates = 0x1 /  	New value: Default\ServiceStartStates = 0x0
2026-12-16 17:54:07 Defender 5007 | Microsoft Defender Antivirus Configuration has changed. If this is an unexpected event you should review the settings as this may be the result of malware. /  	Old value: HKLM\SOFTWARE\Microsoft\Windows Defender\Diagnostics\InitializingComponentProgress = LoadingEngine /  	New value: HKLM\SOFTWARE\Microsoft\Windows Defender\Diagnostics\InitializingComponentProgress = ServiceStartedSuccessfully
2026-12-16 17:54:07 Defender 5007 | Microsoft Defender Antivirus Configuration has changed. If this is an unexpected event you should review the settings as this may be the result of malware. /  	Old value: HKLM\SOFTWARE\Microsoft\Windows Defender\Diagnostics\ProtectionManagementMofHash = cf9285f2102c569d9abfa353403ccaacbde7183d90fe473545220420e32565e1 /  	New value: HKLM\SOFTWARE\Microsoft\Windows Defender\Diagnostics\ProtectionManagementMofHash = d6b5767eb2836149ad40fc6c8845fa8abc858f9c1b8bceaec4425d2e5a653a4e
2026-12-16 17:54:07 Defender 5007 | Microsoft Defender Antivirus Configuration has changed. If this is an unexpected event you should review the settings as this may be the result of malware. /  	Old value: Default\ProductAppDataPath = C:\ProgramData\Microsoft\Windows Defender /  	New value: HKLM\SOFTWARE\Microsoft\Windows Defender\ProductAppDataPath = C:\ProgramData\Microsoft\Windows Defender
2026-12-16 17:54:02 Defender 5007 | Microsoft Defender Antivirus Configuration has changed. If this is an unexpected event you should review the settings as this may be the result of malware. /  	Old value: HKLM\SOFTWARE\Microsoft\Windows Defender\Diagnostics\InitializingComponentProgress = InitNriAgent /  	New value: HKLM\SOFTWARE\Microsoft\Windows Defender\Diagnostics\InitializingComponentProgress = LoadingEngine
2026-12-16 17:53:58 Defender 5007 | Microsoft Defender Antivirus Configuration has changed. If this is an unexpected event you should review the settings as this may be the result of malware. /  	Old value: HKLM\SOFTWARE\Microsoft\Windows Defender\Diagnostics\RolledbackPlatformHealthData = <OVERALL>:<BAD>,<AGE>:<45>,<DIRTY_SHUTDOWNS>:<5><DEADLOCKS_DETECTED>:<0> /  	New value: Default\Diagnostics\RolledbackPlatformHealthData = 0

```
