---
status: proposed
requires-sudo: true
---
# Catch the next stall automatically while it is still live

> [!DRAFT] 2026-12-19, 1ee462d9, vetoable: a design sketch. Build it only if
> the first two remediations prove insufficient.

**Why:** the sampler's row lateness was visible within seconds of onset, and
the stall then lasted 9 minutes. A SYSTEM watchdog loop (a persistent process;
Task Scheduler can't repeat faster than every 1 min) that sees the newest
LHM row more than 5 s old could, in order of decreasing safety:

1. write a timestamped marker and a process snapshot (CPU, threads, handles)
   to C:\ProgramData\crash-recorder\stalls\;
2. take a live kernel dump with no reboot. Candidate API:
   `Get-StorageDiagnosticInfo -IncludeLiveDump`; verify it works here first;
3. run a 20 s WPR trace (`wpr -start GeneralProfile -start GPU -filemode`,
   then `wpr -stop`). This may itself block on a wedged dxgkrnl, so run it last.

Rate-limit it to once per boot, so a recurring stall can't fill the disk.
