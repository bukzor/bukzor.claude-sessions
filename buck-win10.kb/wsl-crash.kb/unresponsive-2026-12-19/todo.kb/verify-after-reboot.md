---
status: open
---
# At the next reboot, verify every recorder came back

- The registry still reads CrashDumpEnabled=2 and kbdhid CrashOnCtrlScroll=1.
  The latter only takes effect from this boot.
- The `crash-recorder-perf` boot task started the collector.
- monit is running (`pgrep -af 'monit -I'`), and
  `monit -c ~/.config/monit/buck-win10.monitrc summary` lists lhm-recorder and
  perf-recorder as OK. This is the stale-pidfile fix's first real boot.
- Optional, and destructive (it reboots): test the Right Ctrl + Scroll Lock
  x2 chord once, when convenient, to confirm a MEMORY.DMP gets written.
