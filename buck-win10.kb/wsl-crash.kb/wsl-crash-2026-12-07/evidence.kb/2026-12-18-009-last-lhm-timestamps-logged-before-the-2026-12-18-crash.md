---
captured: "2026-12-18"
method: ./2026-12-18-009-last-lhm-timestamps-logged-before-the-2026-12-18-crash.sh
---

# Last LHM timestamps logged before the 2026-12-18 crash

```sh
'bash' '-c' 'cd "/mnt/c/Users/worki/AppData/Local/Microsoft/WinGet/Packages/LibreHardwareMonitor.LibreHardwareMonitor_Microsoft.Winget.Source_8wekyb3d8bbwe"; tr "\r" "\n" < LibreHardwareMonitorLog-2026-12-18.csv | head -1 | tr , "\n" | grep -E "^12/18" | awk "{print}" | sed -n "1p;/11:[0-9][0-9]:/p;/12:1/p" | awk "NR==1||/11:5|12:1/" | tail -25'
```

```
12/18/2026 11:58:13
12/18/2026 11:58:23
12/18/2026 11:58:33
12/18/2026 11:58:43
12/18/2026 11:58:53
12/18/2026 11:59:03
12/18/2026 11:59:13
12/18/2026 11:59:23
12/18/2026 11:59:33
12/18/2026 11:59:43
12/18/2026 11:59:53
12/18/2026 12:10:06
12/18/2026 12:10:16
12/18/2026 12:10:26
12/18/2026 12:10:36
12/18/2026 12:10:47
12/18/2026 12:10:57
12/18/2026 12:11:07
12/18/2026 12:11:17
12/18/2026 12:11:27
12/18/2026 12:11:37
12/18/2026 12:11:47
12/18/2026 12:11:57
12/18/2026 12:12:07
12/18/2026 12:13:32
```
