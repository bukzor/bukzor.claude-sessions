---
status: confirmed
evidence: [../evidence.kb/2026-12-19-008-lhm-2026-12-19-row-intervals-over-2-s-and-last-3-rows-before-reset.md, ../evidence.kb/2026-12-19-002-lhm-2026-12-19-every-row-12-28-50-to-last-pre-reset-row-cpu-ram-commit-gpu-mem-disk.md]
---
# The 1 s LHM sampler took 66-95 s per row from 12:29:25 until the reset

Each LHM row is one pass over all sensors (SuperIO, SMU, GPU via the AMD
driver, NVMe/HDD SMART, NICs) followed by a CSV append. Some call in that pass
blocked for about 85 s at a time. The row cadence is a heartbeat, and it pins
the stall's onset to within 1 s, 13 s after the game launched.
