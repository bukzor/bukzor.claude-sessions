#!/bin/sh
# Method for 2026-12-18-012-boots-and-shutdowns-since-2026-12-16-kernel-general-12-13-kernel-power-41-42-107-6008.md -- re-runnable, and fair game to improve in place
# (unlike the capture, which is append-only).
'powershell' '-Command' 'Get-WinEvent -FilterHashtable @{LogName="System"; StartTime=[datetime]"2026-12-16T00:00:00"} | Where-Object { ($_.ProviderName -eq "Microsoft-Windows-Kernel-General" -and $_.Id -in 12,13) -or ($_.ProviderName -eq "Microsoft-Windows-Kernel-Power" -and $_.Id -in 41,42,107,109,506,507) -or $_.Id -eq 6008 -or ($_.ProviderName -eq "Microsoft-Windows-Power-Troubleshooter") } | Sort-Object TimeCreated | ForEach-Object { "{0:yyyy-MM-dd HH:mm:ss} {1} {2} | {3}" -f $_.TimeCreated,$_.ProviderName,$_.Id,(($_.Message -split "`n")[0]) }'
