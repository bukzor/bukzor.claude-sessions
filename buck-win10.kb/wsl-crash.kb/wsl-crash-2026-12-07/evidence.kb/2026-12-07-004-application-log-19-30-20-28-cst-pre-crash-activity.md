---
captured: "2026-12-07"
method: ./2026-12-07-004-application-log-19-30-20-28-cst-pre-crash-activity.sh
---

# Application log 19:30-20:28 CST, pre-crash activity

```sh
'powershell' '-Command' 'Get-WinEvent -FilterHashtable @{LogName="Application"; StartTime=[datetime]"2026-12-07T19:30:00"; EndTime=[datetime]"2026-12-07T20:28:30"} | ForEach-Object { "{0:HH:mm:ss} {1} {2} {3} | {4}" -f $_.TimeCreated,$_.LevelDisplayName,$_.ProviderName,$_.Id,(($_.Message -split "`n")[0]) }'
```

```
19:54:49 Information Microsoft-Windows-Security-SPP 16384 | Successfully scheduled Software Protection service for re-start at 2126-11-14T01:54:49Z. Reason: RulesEngine.
19:54:19 Information Microsoft-Windows-Security-SPP 16394 | Offline downlevel migration succeeded.
19:46:54 Information Microsoft-Windows-AppModel-State 4 | ApiSet Function: DeleteStateContainer returned with Result: -2147020584
19:46:54 Information Microsoft-Windows-AppModel-State 4 | ApiSet Function: DeleteStateAtomValue returned with Result: -2147020584
```
