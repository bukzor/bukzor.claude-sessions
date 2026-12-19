#!/bin/sh
# Method for 2026-12-19-000-boots-shutdowns-sleep-resume-since-2026-12-18-12-00.md -- re-runnable, and fair game to improve in place
# (unlike the capture, which is append-only).
'powershell' '-Command' 'Get-WinEvent -FilterHashtable @{LogName="System"; StartTime=[datetime]"2026-12-18T12:00:00"} | Where-Object { ($_.ProviderName -eq "Microsoft-Windows-Kernel-General" -and $_.Id -in 12,13) -or ($_.ProviderName -eq "Microsoft-Windows-Kernel-Power" -and $_.Id -in 41,42,107,109,506,507) -or $_.Id -eq 6008 -or ($_.ProviderName -eq "Microsoft-Windows-Power-Troubleshooter") -or $_.ProviderName -eq "Microsoft-Windows-WHEA-Logger" } | Sort-Object TimeCreated | ForEach-Object { "{0:yyyy-MM-dd HH:mm:ss} {1} {2} | {3}" -f $_.TimeCreated,$_.ProviderName,$_.Id,(($_.Message -split "`n")[0]) }'
