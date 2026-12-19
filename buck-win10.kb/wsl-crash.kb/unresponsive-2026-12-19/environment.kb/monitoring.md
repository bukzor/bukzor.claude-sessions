# Monitoring in place (as of 2026-12-19)

The same as ../../wsl-crash-2026-12-07/environment.kb/monitoring.md: LHM at 1 s,
lhm-guard, monit lhm-recorder, and enlarged event logs. Nothing that records
DPC/GPU-scheduler state or kernel stacks (../findings.kb/monitoring-blind-to-which-call.md).
Proposals: ../remediations.kb/. Update this file when one is installed.

After the next freeze, read: the LHM CSV gaps
(../evidence.kb/2026-12-19-008-lhm-2026-12-19-row-intervals-over-2-s-and-last-3-rows-before-reset.sh,
with the date adjusted); the stall-window sweep across every event log (…-007-….sh);
and, if installed, MEMORY.DMP and perf.blg.
