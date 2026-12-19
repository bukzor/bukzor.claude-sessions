---
captured: "2026-12-19"
method: ./2026-12-19-022-blg-readability-live-circular-perf-log-copy-vs-in-progress-typeperf-bin-copy.sh
---

# BLG readability: live circular perf log copy vs. in-progress typeperf BIN copy

```sh
'bash' '-c' 'cd /mnt/c/Users/worki/AppData/Local/Temp/perfcheck; ls -la; echo "--- circular copy (p2.blg):"; timeout 60 powershell -Command "relog \$env:TEMP\perfcheck\p2.blg -q" | grep -E "Begin|End|Samples|Unable"; echo "--- typeperf BIN copied 12 s into a 30 s run (tcopy.blg):"; timeout 60 powershell -Command "relog \$env:TEMP\perfcheck\tcopy.blg -q" | grep -E "Begin|End|Samples|Unable"'
```

```
total 25408
drwxrwxrwx 1 bukzor bukzor     4096 Dec 19 17:24 .
drwxrwxrwx 1 bukzor bukzor     4096 Dec 19 17:28 ..
-rwxrwxrwx 1 bukzor bukzor  8978432 Dec 19 17:23 p.blg
-r-xr-xr-x 1 bukzor bukzor 13172736 Dec 19 17:24 p2.blg
-rwxrwxrwx 1 bukzor bukzor  2818048 Dec 19 17:24 t.blg
-rwxrwxrwx 1 bukzor bukzor  1048576 Dec 19 17:24 tcopy.blg
-rwxrwxrwx 1 bukzor bukzor      331 Dec 19 17:24 typeperf.out
--- circular copy (p2.blg):
Unable to read counter information and data from input binary log files.
--- typeperf BIN copied 12 s into a 30 s run (tcopy.blg):
Begin:    12/19/2026 17:23:59
End:      12/19/2026 17:24:08
Samples:  10
```
