#!/bin/sh
# Method for 2026-12-18-005-unexpected-shutdown-6008-message-time-of-last-pre-crash-heartbeat-2026-12-18.md -- re-runnable, and fair game to improve in place
# (unlike the capture, which is append-only).
'powershell' '-Command' 'Get-WinEvent -FilterHashtable @{LogName="System"; Id=6008; StartTime=[datetime]"2026-12-18T12:00:00"} | ForEach-Object { $_.TimeCreated; $_.Message }'
