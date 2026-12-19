#!/bin/sh
# Method for 2026-12-19-022-blg-readability-live-circular-perf-log-copy-vs-in-progress-typeperf-bin-copy.md -- re-runnable, and fair game to improve in place
# (unlike the capture, which is append-only).
'bash' '-c' 'cd /mnt/c/Users/worki/AppData/Local/Temp/perfcheck; ls -la; echo "--- circular copy (p2.blg):"; timeout 60 powershell -Command "relog \$env:TEMP\perfcheck\p2.blg -q" | grep -E "Begin|End|Samples|Unable"; echo "--- typeperf BIN copied 12 s into a 30 s run (tcopy.blg):"; timeout 60 powershell -Command "relog \$env:TEMP\perfcheck\tcopy.blg -q" | grep -E "Begin|End|Samples|Unable"'
