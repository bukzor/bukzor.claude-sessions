---
status: confirmed
evidence: [../evidence.kb/2026-12-19-008-lhm-2026-12-19-row-intervals-over-2-s-and-last-3-rows-before-reset.md, ../evidence.kb/2026-12-19-016-crash-dump-readiness-crashcontrol-crashonctrlscroll-pagefile-keyboard-services.md]
---
# The monitoring showed *that* the sampler stalled, never *what* blocked it

The guard's 90 s staleness test and monit's 6 min threshold never tripped,
because rows still arrived about every 85 s. Even a tripped alarm would have
recorded nothing about the cause. Nothing on the machine captures per-CPU
DPC/interrupt time, per-engine GPU state, or kernel stacks. The dump setting is
CrashDumpEnabled=3 (small), so even a forced bugcheck would have saved only one
stack. This is the systemic finding: the 9-minute live window was spent
without a recorder that could tell a GPU-driver hang from a DPC storm or a
device-lock stall.
