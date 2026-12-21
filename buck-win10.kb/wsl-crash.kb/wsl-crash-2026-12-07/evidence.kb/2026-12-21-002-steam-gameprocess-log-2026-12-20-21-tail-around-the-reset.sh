#!/bin/sh
# Method for 2026-12-21-002-steam-gameprocess-log-2026-12-20-21-tail-around-the-reset.md -- re-runnable, and fair game to improve in place
# (unlike the capture, which is append-only).
'bash' '-c' 'grep -a -n -e "2026-12-2[01]" "/mnt/c/Program Files (x86)/Steam/logs/gameprocess_log.txt" | tail -30 | tr -d "\r"'
