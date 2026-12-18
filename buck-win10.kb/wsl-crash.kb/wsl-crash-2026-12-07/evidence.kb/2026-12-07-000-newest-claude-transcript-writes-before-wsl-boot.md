---
captured: "2026-12-07"
method: ./2026-12-07-000-newest-claude-transcript-writes-before-wsl-boot.sh
---

# Newest Claude transcript writes before WSL boot

```sh
'bash' '-c' 'find ~/.claude/projects ~/.claude/backups -type f -newermt "2026-12-07 20:00" ! -newermt "2026-12-07 20:59:03" -printf "%TY-%Tm-%Td %TT %p\n" | sort | tail -25'
```

```
```
