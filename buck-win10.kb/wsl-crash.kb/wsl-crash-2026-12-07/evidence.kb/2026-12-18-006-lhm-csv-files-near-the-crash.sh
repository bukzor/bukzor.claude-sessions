#!/bin/sh
# Method for 2026-12-18-006-lhm-csv-files-near-the-crash.md -- re-runnable, and fair game to improve in place
# (unlike the capture, which is append-only).
'powershell' '-Command' '$d=Get-ChildItem "$env:LOCALAPPDATA\Microsoft\WinGet\Packages\LibreHardwareMonitor.LibreHardwareMonitor_*" -Directory; $d.FullName; Get-ChildItem $d.FullName -Filter "*.csv" | Sort-Object LastWriteTime -Descending | Select-Object -First 5 Name,Length,LastWriteTime | Format-Table -AutoSize | Out-String -Width 200'
