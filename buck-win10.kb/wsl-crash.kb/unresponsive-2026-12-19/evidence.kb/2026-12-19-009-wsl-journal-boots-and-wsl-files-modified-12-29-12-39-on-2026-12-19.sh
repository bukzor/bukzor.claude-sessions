#!/bin/sh
# Method for 2026-12-19-009-wsl-journal-boots-and-wsl-files-modified-12-29-12-39-on-2026-12-19.md -- re-runnable, and fair game to improve in place
# (unlike the capture, which is append-only).
'bash' '-c' 'journalctl --list-boots --no-pager 2>&1 | tail -3; echo ===; find ~ /var/log -xdev \( -path ~/trash -o -path ~/.cache -o -path "*/node_modules" \) -prune -o -type f -newermt "2026-12-19 12:29:00" ! -newermt "2026-12-19 12:39:00" -printf "%TT %p\n" 2>/dev/null | sort | tail -40'
