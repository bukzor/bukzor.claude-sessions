---
at: 2026-12-07T17:31:24-06:00
source: Steam logs/gameprocess_log.txt (AppID 1422450 adding PID 9324, no exit before the reboot); user report 2026-12-08
confidence: observed
---
Deadlock starts. The user reports being mid-match when the machine "shut down
instantly". After the boot, Deadlock is relaunched at 20:43:13 (PID 18312).
The registry's Reliability TimeStampInterval is 1, so the 6008 last-alive time
(20:27:47) is probably accurate to about a minute. That would mean the machine
stayed off for about 14 minutes until powered back on at 20:42. The user has
not confirmed this.
