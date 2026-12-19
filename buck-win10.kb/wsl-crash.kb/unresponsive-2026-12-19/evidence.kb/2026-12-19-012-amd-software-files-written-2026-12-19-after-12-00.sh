#!/bin/sh
# Method for 2026-12-19-012-amd-software-files-written-2026-12-19-after-12-00.md -- re-runnable, and fair game to improve in place
# (unlike the capture, which is append-only).
'bash' '-c' 'find /mnt/c/Users/worki/AppData/Local/AMD /mnt/c/ProgramData/AMD -type f -newermt "2026-12-19 12:00" -printf "%TT %s %p\n" 2>/dev/null | sort'
