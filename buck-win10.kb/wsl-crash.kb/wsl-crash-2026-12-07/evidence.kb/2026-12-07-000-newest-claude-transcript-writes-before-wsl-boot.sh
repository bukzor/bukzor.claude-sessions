#!/bin/sh
# Method for 2026-12-07-000-newest-claude-transcript-writes-before-wsl-boot.md -- re-runnable, and fair game to improve in place
# (unlike the capture, which is append-only).
'bash' '-c' 'find ~/.claude/projects ~/.claude/backups -type f -newermt "2026-12-07 20:00" ! -newermt "2026-12-07 20:59:03" -printf "%TY-%Tm-%Td %TT %p\n" | sort | tail -25'
