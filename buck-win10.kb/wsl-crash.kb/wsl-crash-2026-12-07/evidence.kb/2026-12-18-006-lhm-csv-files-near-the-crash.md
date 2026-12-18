---
captured: "2026-12-18"
method: ./2026-12-18-006-lhm-csv-files-near-the-crash.sh
---

# LHM CSV files near the crash

```sh
'powershell' '-Command' '$d=Get-ChildItem "$env:LOCALAPPDATA\Microsoft\WinGet\Packages\LibreHardwareMonitor.LibreHardwareMonitor_*" -Directory; $d.FullName; Get-ChildItem $d.FullName -Filter "*.csv" | Sort-Object LastWriteTime -Descending | Select-Object -First 5 Name,Length,LastWriteTime | Format-Table -AutoSize | Out-String -Width 200'
```

```
C:\Users\worki\AppData\Local\Microsoft\WinGet\Packages\LibreHardwareMonitor.LibreHardwareMonitor_Microsoft.Winget.Source_8wekyb3d8bbwe

Name                                     Length LastWriteTime         
----                                     ------ -------------         
LibreHardwareMonitorLog-2026-12-18.csv    56372 12/18/2026 12:16:54 PM
LibreHardwareMonitorLog-2026-12-17.csv    28026 12/17/2026 10:53:34 PM
LibreHardwareMonitorLog-2026-12-16.csv  9830834 12/16/2026 10:23:48 PM
LibreHardwareMonitorLog-2026-12-15.csv 10177458 12/15/2026 11:59:53 PM
LibreHardwareMonitorLog-2026-12-14.csv    66246 12/14/2026 11:59:57 PM



```
