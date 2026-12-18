---
captured: "2026-12-18"
method: ./2026-12-18-005-unexpected-shutdown-6008-message-time-of-last-pre-crash-heartbeat-2026-12-18.sh
---

# Unexpected-shutdown 6008 message (time of last pre-crash heartbeat), 2026-12-18

```sh
'powershell' '-Command' 'Get-WinEvent -FilterHashtable @{LogName="System"; Id=6008; StartTime=[datetime]"2026-12-18T12:00:00"} | ForEach-Object { $_.TimeCreated; $_.Message }'
```

```

Friday, December 18, 2026 12:12:51 PM
The previous system shutdown at 11:59:53 AM on ?12/?18/?2026 was unexpected.


```
