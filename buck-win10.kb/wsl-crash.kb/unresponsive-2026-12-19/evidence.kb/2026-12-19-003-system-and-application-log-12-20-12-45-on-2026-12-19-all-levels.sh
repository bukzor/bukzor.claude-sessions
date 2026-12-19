#!/bin/sh
# Method for 2026-12-19-003-system-and-application-log-12-20-12-45-on-2026-12-19-all-levels.md -- re-runnable, and fair game to improve in place
# (unlike the capture, which is append-only).
'powershell' '-Command' 'foreach ($l in "System","Application") { "=== $l"; Get-WinEvent -FilterHashtable @{LogName=$l; StartTime=[datetime]"2026-12-19T12:20:00"; EndTime=[datetime]"2026-12-19T12:45:00"} -ErrorAction SilentlyContinue | Sort-Object TimeCreated | ForEach-Object { "{0:HH:mm:ss} L{1} {2} {3} | {4}" -f $_.TimeCreated,$_.Level,$_.ProviderName,$_.Id,((($_.Message -split "`n")[0..1]) -join " ").Substring(0,[Math]::Min(220,((($_.Message -split "`n")[0..1]) -join " ").Length)) } }'
