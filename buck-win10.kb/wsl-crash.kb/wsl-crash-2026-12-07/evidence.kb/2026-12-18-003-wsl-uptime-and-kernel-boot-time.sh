#!/bin/sh
# Method for 2026-12-18-003-wsl-uptime-and-kernel-boot-time.md -- re-runnable, and fair game to improve in place
# (unlike the capture, which is append-only).
'bash' '-c' 'uptime -s; uptime; date -Is'
