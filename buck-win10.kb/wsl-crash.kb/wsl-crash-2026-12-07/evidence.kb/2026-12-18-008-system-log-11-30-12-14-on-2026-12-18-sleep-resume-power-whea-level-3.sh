#!/bin/sh
# Method for 2026-12-18-008-system-log-11-30-12-14-on-2026-12-18-sleep-resume-power-whea-level-3.md -- re-runnable, and fair game to improve in place
# (unlike the capture, which is append-only).
'powershell' '-Command' 'Get-WinEvent -FilterHashtable @{LogName="System"; StartTime=[datetime]"2026-12-18T11:30:00"; EndTime=[datetime]"2026-12-18T12:14:00"} | Where-Object { $_.Level -le 3 -or $_.ProviderName -match "Power|WHEA|Kernel-General|Kernel-Boot|EventLog|Sleep" } | Sort-Object TimeCreated | ForEach-Object { "{0:yyyy-MM-dd HH:mm:ss} L{1} {2} {3} | {4}" -f $_.TimeCreated,$_.Level,$_.ProviderName,$_.Id,(($_.Message -split "`n")[0..2] -join " / ") }'
