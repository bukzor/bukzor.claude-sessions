#!/bin/sh
# Method for 2026-12-18-007-lhm-csv-structure-2026-12-16-18-line-count-line-lengths-first-last-timestamps-per-line.md -- re-runnable, and fair game to improve in place
# (unlike the capture, which is append-only).
'bash' '-c' 'cd "/mnt/c/Users/worki/AppData/Local/Microsoft/WinGet/Packages/LibreHardwareMonitor.LibreHardwareMonitor_Microsoft.Winget.Source_8wekyb3d8bbwe"; for f in LibreHardwareMonitorLog-2026-12-1[5678].csv; do echo "== $f bytes=$(wc -c <"$f") LF=$(tr -cd "\n" <"$f" | wc -c) CR=$(tr -cd "\r" <"$f" | wc -c)"; tr "\r" "\n" <"$f" | grep -v "^$" | awk -F, "{n=NF; printf \"line %d: len=%d fields=%d f1=[%s] f2=[%s] f3=[%s] last=[%s]\n\", NR, length(\$0), n, substr(\$1,1,40), substr(\$2,1,40), substr(\$3,1,40), substr(\$n,1,40)}" | sed -n "1,4p;\$p"; done'
