#!/bin/sh
# Method for 2026-12-18-016-lhm-daily-csvs-header-health-sensor-columns-and-row-count-all-days.md -- re-runnable, and fair game to improve in place
# (unlike the capture, which is append-only).
'bash' '-c' 'cd "/mnt/c/Users/worki/AppData/Local/Microsoft/WinGet/Packages/LibreHardwareMonitor.LibreHardwareMonitor_Microsoft.Winget.Source_8wekyb3d8bbwe"; for f in LibreHardwareMonitorLog-*.csv; do id=$(head -c 200 "$f" | cut -d, -f2); printf "%s bytes=%s lines=%s col2=[%s]\n" "$f" "$(wc -c <"$f")" "$(tr -cd "\n" <"$f" | wc -c)" "$id"; done'
