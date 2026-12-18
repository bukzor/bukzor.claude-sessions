#!/bin/sh
# Method for 2026-12-07-004-application-log-19-30-20-28-cst-pre-crash-activity.md -- re-runnable, and fair game to improve in place
# (unlike the capture, which is append-only).
'powershell' '-Command' 'Get-WinEvent -FilterHashtable @{LogName="Application"; StartTime=[datetime]"2026-12-07T19:30:00"; EndTime=[datetime]"2026-12-07T20:28:30"} | ForEach-Object { "{0:HH:mm:ss} {1} {2} {3} | {4}" -f $_.TimeCreated,$_.LevelDisplayName,$_.ProviderName,$_.Id,(($_.Message -split "`n")[0]) }'
