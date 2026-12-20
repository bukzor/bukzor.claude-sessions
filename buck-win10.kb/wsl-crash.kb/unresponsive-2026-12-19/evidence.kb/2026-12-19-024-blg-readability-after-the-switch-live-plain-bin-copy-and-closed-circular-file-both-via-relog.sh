#!/bin/sh
# Method for 2026-12-19-024-blg-readability-after-the-switch-live-plain-bin-copy-and-closed-circular-file-both-via-relog.md -- re-runnable, and fair game to improve in place
# (unlike the capture, which is append-only).
# Copies the live and the closed perf logs to %TEMP% (the live one can't be
# relogged in place) and has relog summarize each. Then uses WSL stat, because
# PowerShell's listing shows an open file's size and mtime as of when it opened.
cd ~/trash || exit
cat > perf-verify.ps1 <<'EOF'
$d='C:\ProgramData\crash-recorder'; $t="$env:TEMP\perfcheck"; New-Item -ItemType Directory -Force $t | Out-Null
Get-ChildItem $d -Filter 'perf*.blg' | Format-Table Name,Length,LastWriteTime -AutoSize
Copy-Item "$d\perf_000001.blg" "$t\live.blg" -Force
Copy-Item "$d\perf-circular-20261219-2050.blg" "$t\circ.blg" -Force
foreach ($f in 'live','circ') { "== $f"; relog "$t\$f.blg" 2>&1 | Select-Object -Last 8 }
EOF
powershell ./perf-verify.ps1 </dev/null
stat -c "%s %y %n" /mnt/c/ProgramData/crash-recorder/perf*.blg
