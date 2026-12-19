#!/bin/sh
# Method for 2026-12-19-008-lhm-2026-12-19-row-intervals-over-2-s-and-last-3-rows-before-reset.md -- re-runnable, and fair game to improve in place
# (unlike the capture, which is append-only).
'bash' '-c' 'cd "/mnt/c/Users/worki/AppData/Local/Microsoft/WinGet/Packages/LibreHardwareMonitor.LibreHardwareMonitor_Microsoft.Winget.Source_8wekyb3d8bbwe"; tr -d "\r" < LibreHardwareMonitorLog-2026-12-19.csv | awk -F, "NR>2 { t=\$1; gsub(/\"/,\"\",t); split(t,a,\" \"); split(a[2],h,\":\"); s=h[1]*3600+h[2]*60+h[3]; if (p!=\"\" && s-ps>2) printf \"gap %4ds  %s -> %s\n\", s-ps, p, a[2]; p=a[2]; ps=s }" | tail -25'
