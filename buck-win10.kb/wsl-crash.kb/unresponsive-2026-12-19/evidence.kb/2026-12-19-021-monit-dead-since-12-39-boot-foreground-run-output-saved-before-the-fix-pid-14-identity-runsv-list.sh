#!/bin/sh
# Method for 2026-12-19-021-monit-dead-since-12-39-boot-foreground-run-output-saved-before-the-fix-pid-14-identity-runsv-list.md -- re-runnable, and fair game to improve in place
# (unlike the capture, which is append-only).
'bash' '-c' 'echo "--- ~/trash/monit-fg.out (monit -I run at 17:27, pidfile then held 14):"; cat ~/trash/monit-fg.out; echo "--- PID 14 now:"; ps -o pid,user,cmd -p 14; echo "--- runsv:"; pgrep -af runsv'
