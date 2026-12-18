#!/bin/sh
# Method for 2026-12-07-001-crash-marker-events-6008-41-whea-18-1001-full-xml.md -- re-runnable, and fair game to improve in place
# (unlike the capture, which is append-only).
'powershell' '-Command' 'Get-WinEvent -FilterHashtable @{LogName="System"; StartTime=[datetime]"2026-12-07T20:42:00"; EndTime=[datetime]"2026-12-07T20:43:00"} | Where-Object { $_.Id -in 6008,41,18,1001 } | ForEach-Object { "==== " + $_.TimeCreated + " " + $_.ProviderName + " " + $_.Id; $_.Message; $_.ToXml(); "" }'
