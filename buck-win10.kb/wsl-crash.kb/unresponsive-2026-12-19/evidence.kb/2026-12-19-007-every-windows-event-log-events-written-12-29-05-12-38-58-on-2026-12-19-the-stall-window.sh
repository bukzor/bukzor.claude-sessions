#!/bin/sh
# Method for 2026-12-19-007-every-windows-event-log-events-written-12-29-05-12-38-58-on-2026-12-19-the-stall-window.md -- re-runnable, and fair game to improve in place
# (unlike the capture, which is append-only).
'powershell' '-Command' '$s=[datetime]"2026-12-19T12:29:05"; $e=[datetime]"2026-12-19T12:38:58"; Get-WinEvent -ListLog * -ErrorAction SilentlyContinue | Where-Object { $_.RecordCount -gt 0 -and $_.LastWriteTime -ge $s } | ForEach-Object { $n=$_.LogName; Get-WinEvent -FilterHashtable @{LogName=$n; StartTime=$s; EndTime=$e} -ErrorAction SilentlyContinue } | Sort-Object TimeCreated | ForEach-Object { "{0:HH:mm:ss.fff} {1} | {2} {3} | {4}" -f $_.TimeCreated,$_.LogName,$_.ProviderName,$_.Id,(($_.Message -split "`n")[0]) }'
