---
captured: "2026-12-18"
method: ./2026-12-18-016-lhm-daily-csvs-header-health-sensor-columns-and-row-count-all-days.sh
---

# LHM daily CSVs: header health (sensor columns) and row count, all days

```sh
'bash' '-c' 'cd "/mnt/c/Users/worki/AppData/Local/Microsoft/WinGet/Packages/LibreHardwareMonitor.LibreHardwareMonitor_Microsoft.Winget.Source_8wekyb3d8bbwe"; for f in LibreHardwareMonitorLog-*.csv; do id=$(head -c 200 "$f" | cut -d, -f2); printf "%s bytes=%s lines=%s col2=[%s]\n" "$f" "$(wc -c <"$f")" "$(tr -cd "\n" <"$f" | wc -c)" "$id"; done'
```

```
LibreHardwareMonitorLog-2026-12-08.csv bytes=954611 lines=780 col2=[/lpc/nct6796dr/0/control/0]
LibreHardwareMonitorLog-2026-12-09.csv bytes=9771849 lines=8072 col2=[/lpc/nct6796dr/0/control/0]
LibreHardwareMonitorLog-2026-12-10.csv bytes=60806 lines=0 col2=[Time]
LibreHardwareMonitorLog-2026-12-11.csv bytes=3055242 lines=2367 col2=[/lpc/nct6796dr/0/control/0]
LibreHardwareMonitorLog-2026-12-12.csv bytes=2676101 lines=1807 col2=[Time]
LibreHardwareMonitorLog-2026-12-13.csv bytes=37926 lines=0 col2=[Time]
LibreHardwareMonitorLog-2026-12-14.csv bytes=66246 lines=0 col2=[Time]
LibreHardwareMonitorLog-2026-12-15.csv bytes=10177458 lines=8625 col2=[/lpc/nct6796dr/0/control/0]
LibreHardwareMonitorLog-2026-12-16.csv bytes=9830834 lines=8028 col2=[/lpc/nct6796dr/0/control/0]
LibreHardwareMonitorLog-2026-12-17.csv bytes=28026 lines=0 col2=[Time]
LibreHardwareMonitorLog-2026-12-18.csv bytes=84092 lines=41 col2=[Time]
```
