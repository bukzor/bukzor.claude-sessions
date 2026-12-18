---
captured: "2026-12-18"
method: ./2026-12-18-011-application-log-11-40-12-13-on-2026-12-18-pre-crash-activity.sh
---

# Application log 11:40-12:13 on 2026-12-18 (pre-crash activity)

```sh
'powershell' '-Command' 'Get-WinEvent -FilterHashtable @{LogName="Application"; StartTime=[datetime]"2026-12-18T11:40:00"; EndTime=[datetime]"2026-12-18T12:13:00"} | Sort-Object TimeCreated | ForEach-Object { "{0:yyyy-MM-dd HH:mm:ss} L{1} {2} {3} | {4}" -f $_.TimeCreated,$_.Level,$_.ProviderName,$_.Id,(($_.Message -split "`n")[0..1] -join " / ") }'
```

```
2026-12-18 11:51:47 L4 Microsoft-Windows-Security-SPP 16394 | Offline downlevel migration succeeded.
2026-12-18 11:52:17 L4 Microsoft-Windows-Security-SPP 16384 | Successfully scheduled Software Protection service for re-start at 2126-11-24T17:52:17Z. Reason: RulesEngine.
2026-12-18 12:12:51 L4 Microsoft-Windows-User Profiles Service 1531 | The User Profile Service has started successfully.   / 
2026-12-18 12:12:51 L4 Microsoft-Windows-WMI 5615 | Windows Management Instrumentation Service started sucessfully
2026-12-18 12:12:52 L4 Microsoft-Windows-WMI 5617 | Windows Management Instrumentation Service subsystems initialized successfully
2026-12-18 12:12:53 L4 Microsoft-Windows-Winlogon 6003 | The winlogon notification subscriber <SessionEnv> was unavailable to handle a critical notification event.
2026-12-18 12:12:54 L4 Microsoft-Windows-Winlogon 6000 | The winlogon notification subscriber <SessionEnv> was unavailable to handle a notification event.
2026-12-18 12:12:58 L4 Windows Error Reporting 1001 | Fault bucket , type 0 / Event Name: LiveKernelEvent
2026-12-18 12:12:58 L4 Microsoft-Windows-Search 1003 | The Windows Search Service started. / 
2026-12-18 12:12:59 L4 Windows Error Reporting 1001 | Fault bucket , type 0 / Event Name: LiveKernelEvent
2026-12-18 12:12:59 L4 Windows Error Reporting 1001 | Fault bucket , type 0 / Event Name: LiveKernelEvent
```
