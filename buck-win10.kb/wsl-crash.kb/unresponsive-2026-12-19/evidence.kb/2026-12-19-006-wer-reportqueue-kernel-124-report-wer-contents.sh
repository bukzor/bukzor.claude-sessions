#!/bin/sh
# Method for 2026-12-19-006-wer-reportqueue-kernel-124-report-wer-contents.md -- re-runnable, and fair game to improve in place
# (unlike the capture, which is append-only).
'powershell' '-Command' 'Get-ChildItem C:\ProgramData\Microsoft\Windows\WER\ReportQueue -Directory | Where-Object Name -like "Kernel_124*" | ForEach-Object { "===== " + $_.Name; Get-ChildItem $_.FullName | Format-Table Name,Length,LastWriteTime -AutoSize | Out-String -Width 200; $w = Join-Path $_.FullName "Report.wer"; if (Test-Path $w) { Get-Content $w -Encoding Unicode | Select-String -Pattern "^(EventType|EventTime|Sig\[|DynamicSig\[|AppName|FriendlyEventName|ConsentKey|ReportDescription|Response)" } }'
