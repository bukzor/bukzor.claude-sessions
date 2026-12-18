#!/bin/sh
# Method for 2026-12-18-011-application-log-11-40-12-13-on-2026-12-18-pre-crash-activity.md -- re-runnable, and fair game to improve in place
# (unlike the capture, which is append-only).
'powershell' '-Command' 'Get-WinEvent -FilterHashtable @{LogName="Application"; StartTime=[datetime]"2026-12-18T11:40:00"; EndTime=[datetime]"2026-12-18T12:13:00"} | Sort-Object TimeCreated | ForEach-Object { "{0:yyyy-MM-dd HH:mm:ss} L{1} {2} {3} | {4}" -f $_.TimeCreated,$_.Level,$_.ProviderName,$_.Id,(($_.Message -split "`n")[0..1] -join " / ") }'
