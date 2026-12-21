#!/bin/bash
# Print selected LHM CSV columns for a time window, one row per STEP seconds.
# Usage: lhm-window.sh DATE START END STEP COL...   (DATE=YYYY-MM-DD, times HH:MM:SS)
#        lhm-window.sh DATE --labels               (index, sensor id, label for every column)
# Methods for evidence captures call this; improve in place.
set -euo pipefail
d=$1; shift
csv="/mnt/c/Users/worki/AppData/Local/Microsoft/WinGet/Packages/LibreHardwareMonitor.LibreHardwareMonitor_Microsoft.Winget.Source_8wekyb3d8bbwe/LibreHardwareMonitorLog-$d.csv"
if [[ $1 == --labels ]]; then
  tr -d '\r\0' < "$csv" | awk -F, 'NR==1{for(i=1;i<=NF;i++)id[i]=$i} NR==2{for(i=1;i<=NF;i++)printf "%d\t%s\t%s\n",i,id[i],$i; exit}'
  exit
fi
start=$1 end=$2 step=$3; shift 3
tr -d '\r\0' < "$csv" | awk -F, -v start="$start" -v end="$end" -v step="$step" -v cols="$*" '
  BEGIN { n = split(cols, c, " ") }
  NR == 2 { for (i = 1; i <= n; i++) { l = $c[i]; gsub(/"/, "", l); hdr = hdr sprintf("%s=%s ", c[i], l) } print "# " hdr; next }
  NR < 3 || NF < 2 { next }
  { split($1, a, " "); t = a[2]; if (t < start || t > end) next
    split(t, h, ":"); s = h[1]*3600 + h[2]*60 + h[3]
    if (last != "" && s - last < step) next
    last = s; line = t
    for (i = 1; i <= n; i++) line = line sprintf(" %s", $c[i])
    print line }'
