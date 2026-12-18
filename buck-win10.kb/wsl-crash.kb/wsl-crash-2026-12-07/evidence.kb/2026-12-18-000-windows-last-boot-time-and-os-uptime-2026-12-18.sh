#!/bin/sh
# Method for 2026-12-18-000-windows-last-boot-time-and-os-uptime-2026-12-18.md -- re-runnable, and fair game to improve in place
# (unlike the capture, which is append-only).
'powershell' '-Command' '(Get-CimInstance Win32_OperatingSystem).LastBootUpTime; Get-Date'
