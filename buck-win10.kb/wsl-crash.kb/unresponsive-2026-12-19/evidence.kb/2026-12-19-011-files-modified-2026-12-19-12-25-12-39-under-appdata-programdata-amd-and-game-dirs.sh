#!/bin/sh
# Method for 2026-12-19-011-files-modified-2026-12-19-12-25-12-39-under-appdata-programdata-amd-and-game-dirs.md -- re-runnable, and fair game to improve in place
# (unlike the capture, which is append-only).
'bash' '-c' 'for d in /mnt/c/Users/worki/AppData/Local /mnt/c/Users/worki/AppData/LocalLow /mnt/c/Users/worki/AppData/Roaming /mnt/c/ProgramData/AMD "/mnt/c/Program Files (x86)/Steam/logs"; do find "$d" -xdev -type f -newermt "2026-12-19 12:25:00" ! -newermt "2026-12-19 12:39:00" -printf "%TT %s %p\n" 2>/dev/null; done | sort | grep -v -E "/(Microsoft/Edge|Google/Chrome)/.*(Cache|Code Cache)/" | head -80; echo ===; find /mnt/c/Users/worki/AppData /mnt/c/ProgramData "/mnt/c/Program Files (x86)/Steam/steamapps/common" -maxdepth 4 -iname "*abyssal*" 2>/dev/null'
