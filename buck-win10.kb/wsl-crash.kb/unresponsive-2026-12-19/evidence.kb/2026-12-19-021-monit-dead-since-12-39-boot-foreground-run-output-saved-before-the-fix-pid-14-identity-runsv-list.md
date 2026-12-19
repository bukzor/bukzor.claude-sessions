---
captured: "2026-12-19"
method: ./2026-12-19-021-monit-dead-since-12-39-boot-foreground-run-output-saved-before-the-fix-pid-14-identity-runsv-list.sh
---

# Monit dead since 12:39 boot: foreground run output (saved before the fix), PID 14 identity, runsv list

```sh
'bash' '-c' 'echo "--- ~/trash/monit-fg.out (monit -I run at 17:27, pidfile then held 14):"; cat ~/trash/monit-fg.out; echo "--- PID 14 now:"; ps -o pid,user,cmd -p 14; echo "--- runsv:"; pgrep -af runsv'
```

```
--- ~/trash/monit-fg.out (monit -I run at 17:27, pidfile then held 14):
Monit daemon with PID 14 awakened
--- PID 14 now:
    PID USER     CMD
     14 root     runsv crond
--- runsv:
8 /usr/sbin/runsvdir /etc/service
12 runsv monit
13 runsv sshd
14 runsv crond
15 runsv dwm-daily-restart
21 runsv deadlock-builds
22 runsv tailscaled
24 runsv windows-appdata
113873 /bin/bash /home/bukzor/.claude/skills/incident-forensics/bin/incident-forensics-capture --title Monit dead since 12:39 boot: foreground run output (saved before the fix), PID 14 identity, runsv list -- bash -c echo "--- ~/trash/monit-fg.out (monit -I run at 17:27, pidfile then held 14):"; cat ~/trash/monit-fg.out; echo "--- PID 14 now:"; ps -o pid,user,cmd -p 14; echo "--- runsv:"; pgrep -af runsv
113888 sh evidence.kb/2026-12-19-021-monit-dead-since-12-39-boot-foreground-run-output-saved-before-the-fix-pid-14-identity-runsv-list.sh
```
