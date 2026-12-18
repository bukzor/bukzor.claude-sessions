---
captured: "2026-12-07"
method: ./2026-12-07-000-windows-last-boot-time-and-os-uptime.sh
---

# Windows last boot time and OS uptime

```sh
'powershell' '-Command' '(Get-CimInstance Win32_OperatingSystem).LastBootUpTime; Get-Date'
```

```

Monday, December 7, 2026 8:42:21 PM
Monday, December 7, 2026 10:22:04 PM


```
