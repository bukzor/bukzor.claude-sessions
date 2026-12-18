#!/bin/sh
# Method for 2026-12-18-015-steam-gameprocess-log-tail-deadlock-1422450-session-around-crash.md -- re-runnable, and fair game to improve in place
# (unlike the capture, which is append-only).
'bash' '-c' 'grep -a -n -e "2026-12-1[78]" "/mnt/c/Program Files (x86)/Steam/logs/gameprocess_log.txt" | tail -30 | tr -d "\r"'
