---
captured: "2026-12-18"
method: ./2026-12-18-000-windows-last-boot-time-and-os-uptime-2026-12-18.sh
---

# Windows last boot time and OS uptime (2026-12-18)

```sh
'powershell' '-Command' '(Get-CimInstance Win32_OperatingSystem).LastBootUpTime; Get-Date'
```

```

Friday, December 18, 2026 12:12:45 PM
Friday, December 18, 2026 12:16:43 PM


```
