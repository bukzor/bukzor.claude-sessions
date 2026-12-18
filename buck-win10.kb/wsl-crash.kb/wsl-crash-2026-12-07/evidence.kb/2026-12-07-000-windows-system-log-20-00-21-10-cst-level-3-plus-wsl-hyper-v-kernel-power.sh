#!/bin/sh
# Method for 2026-12-07-000-windows-system-log-20-00-21-10-cst-level-3-plus-wsl-hyper-v-kernel-power.md -- re-runnable, and fair game to improve in place
# (unlike the capture, which is append-only).
'powershell' '-Command' 'Get-WinEvent -FilterHashtable @{LogName="System"; StartTime=[datetime]"2026-12-07T20:00:00"; EndTime=[datetime]"2026-12-07T21:10:00"} | Select-Object TimeCreated,Id,LevelDisplayName,ProviderName,Message | Format-List'
