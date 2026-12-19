#!/bin/sh
# Method for 2026-12-19-013-steam-gameprocess-log-abyssal-lapidary-3797790-sessions-since-2026-12-17.md -- re-runnable, and fair game to improve in place
# (unlike the capture, which is append-only).
'bash' '-c' 'grep -a -h -E "AppID 3797790 (adding PID .*Shipping|no longer tracking)" "/mnt/c/Program Files (x86)/Steam/logs/gameprocess_log.txt" | cut -c1-100'
