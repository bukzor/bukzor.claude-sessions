---
status: confirmed
evidence:
  - ../evidence.kb/2026-12-19-021-monit-dead-since-12-39-boot-foreground-run-output-saved-before-the-fix-pid-14-identity-runsv-list.md
---
# monit, the alarm for both recorders, had not run since the 12:39 boot

monit's pidfile (`~/.local/state/monit/pid`, 12-18 16:59) held 14. After
today's boot, PID 14 is root's `runsv crond`. Each start found "PID 14
alive", printed "Monit daemon with PID 14 awakened", and exited 0, and runsv
restarted it in a silent loop. So the lhm-recorder alarm was blind all
afternoon. WSL boots hand out nearly the same low PIDs, so this would have
come back on any boot whose start order put another process at the stale PID.
This is the "crashed watchdog buys false confidence" case.
**Fixed 2026-12-19 17:27:** `~/.config/runit/buck-win10/monit/run` now
removes the pidfile before exec (under runsv it is always stale). monit
came up at once (pid 112961).
