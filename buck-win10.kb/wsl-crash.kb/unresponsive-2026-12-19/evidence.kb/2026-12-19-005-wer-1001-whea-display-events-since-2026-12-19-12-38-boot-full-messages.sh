#!/bin/sh
# Method for 2026-12-19-005-wer-1001-whea-display-events-since-2026-12-19-12-38-boot-full-messages.md -- re-runnable, and fair game to improve in place
# (unlike the capture, which is append-only).
'powershell' '-Command' 'Get-WinEvent -FilterHashtable @{LogName="Application","System"; StartTime=[datetime]"2026-12-19T12:38:00"} | Where-Object { $_.Id -eq 1001 -or $_.ProviderName -match "WHEA|Display|amdkmdag|LiveKernel" -or $_.Id -in 4101,141,117,1002 } | Sort-Object TimeCreated | ForEach-Object { "----- {0:HH:mm:ss} {1} {2} {3}" -f $_.TimeCreated,$_.LogName,$_.ProviderName,$_.Id; $_.Message }'
