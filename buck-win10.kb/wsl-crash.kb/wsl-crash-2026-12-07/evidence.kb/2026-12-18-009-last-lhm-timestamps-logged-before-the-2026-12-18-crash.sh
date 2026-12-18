#!/bin/sh
# Method for 2026-12-18-009-last-lhm-timestamps-logged-before-the-2026-12-18-crash.md -- re-runnable, and fair game to improve in place
# (unlike the capture, which is append-only).
'bash' '-c' 'cd "/mnt/c/Users/worki/AppData/Local/Microsoft/WinGet/Packages/LibreHardwareMonitor.LibreHardwareMonitor_Microsoft.Winget.Source_8wekyb3d8bbwe"; tr "\r" "\n" < LibreHardwareMonitorLog-2026-12-18.csv | head -1 | tr , "\n" | grep -E "^12/18" | awk "{print}" | sed -n "1p;/11:[0-9][0-9]:/p;/12:1/p" | awk "NR==1||/11:5|12:1/" | tail -25'
