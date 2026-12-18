#!/bin/sh
# Method for 2026-12-07-000-windows-last-boot-time-and-os-uptime.md -- re-runnable, and fair game to improve in place
# (unlike the capture, which is append-only).
'powershell' '-Command' '(Get-CimInstance Win32_OperatingSystem).LastBootUpTime; Get-Date'
