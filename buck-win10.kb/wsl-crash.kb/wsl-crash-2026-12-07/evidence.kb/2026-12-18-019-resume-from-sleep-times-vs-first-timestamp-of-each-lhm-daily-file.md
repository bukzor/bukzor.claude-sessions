---
captured: "2026-12-18"
method: ./2026-12-18-019-resume-from-sleep-times-vs-first-timestamp-of-each-lhm-daily-file.sh
---

# Resume-from-sleep times vs first timestamp of each LHM daily file

```sh
'bash' '-c' 'powershell -Command "Get-WinEvent -FilterHashtable @{LogName=\"System\"; ProviderName=\"Microsoft-Windows-Power-Troubleshooter\"; Id=1; StartTime=[datetime]\"2026-12-08\"} | Sort-Object TimeCreated | ForEach-Object { \"resume {0:yyyy-MM-dd HH:mm:ss}\" -f \$_.TimeCreated }; Get-WinEvent -FilterHashtable @{LogName=\"System\"; ProviderName=\"Microsoft-Windows-Kernel-General\"; Id=12; StartTime=[datetime]\"2026-12-08\"} | Sort-Object TimeCreated | ForEach-Object { \"boot   {0:yyyy-MM-dd HH:mm:ss}\" -f \$_.TimeCreated }" </dev/null; cd "/mnt/c/Users/worki/AppData/Local/Microsoft/WinGet/Packages/LibreHardwareMonitor.LibreHardwareMonitor_Microsoft.Winget.Source_8wekyb3d8bbwe"; for f in LibreHardwareMonitorLog-*.csv; do h=$(head -c 80 "$f" | cut -d, -f2); case $h in Time) s=POISONED; t=$(head -c 40 "$f" | cut -d, -f3);; *) s=ok; t=$(sed -n 3p "$f" | cut -d, -f1);; esac; echo "file   $f $s first=$t"; done'
```

```
resume 2026-12-10 15:31:07
resume 2026-12-11 14:32:00
resume 2026-12-12 11:14:50
resume 2026-12-13 13:27:05
resume 2026-12-14 14:46:14
resume 2026-12-17 18:59:29
resume 2026-12-18 08:24:05
boot   2026-12-09 01:00:18
boot   2026-12-09 01:02:01
boot   2026-12-11 15:37:55
boot   2026-12-12 15:16:46
boot   2026-12-16 17:53:52
boot   2026-12-18 12:12:45
file   LibreHardwareMonitorLog-2026-12-08.csv ok first=12/08/2026 21:50:16
file   LibreHardwareMonitorLog-2026-12-09.csv ok first=12/09/2026 00:00:08
file   LibreHardwareMonitorLog-2026-12-10.csv POISONED first=12/10/2026 15:31:09
file   LibreHardwareMonitorLog-2026-12-11.csv ok first=12/11/2026 00:00:09
file   LibreHardwareMonitorLog-2026-12-12.csv POISONED first=12/12/2026 11:14:51
file   LibreHardwareMonitorLog-2026-12-13.csv POISONED first=12/13/2026 13:27:07
file   LibreHardwareMonitorLog-2026-12-14.csv POISONED first=12/14/2026 14:46:16
file   LibreHardwareMonitorLog-2026-12-15.csv ok first=12/15/2026 00:00:07
file   LibreHardwareMonitorLog-2026-12-16.csv ok first=12/16/2026 00:00:03
file   LibreHardwareMonitorLog-2026-12-17.csv POISONED first=12/17/2026 18:59:30
file   LibreHardwareMonitorLog-2026-12-18.csv POISONED first=12/18/2026 08:24:06
```
