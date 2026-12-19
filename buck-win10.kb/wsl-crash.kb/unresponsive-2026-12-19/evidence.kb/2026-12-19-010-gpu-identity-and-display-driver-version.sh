#!/bin/sh
# Method for 2026-12-19-010-gpu-identity-and-display-driver-version.md -- re-runnable, and fair game to improve in place
# (unlike the capture, which is append-only).
'powershell' '-Command' 'Get-CimInstance Win32_VideoController | Format-List Name,DriverVersion,DriverDate,AdapterRAM,VideoProcessor,PNPDeviceID | Out-String -Width 200'
