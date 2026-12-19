---
status: likely
evidence: [../evidence.kb/2026-12-19-002-lhm-2026-12-19-every-row-12-28-50-to-last-pre-reset-row-cpu-ram-commit-gpu-mem-disk.md]
---
# The GPU load reading froze at 83.0 while other GPU readings moved

GPU core load is exactly 83.0 in all 5 slow rows, including 12:36:23, after
the game had exited and its VRAM was released. GPU memory used, D3D dedicated
memory and FPS did change between those rows. A real 83% load with no game
running is implausible, so the value is probably stale: a failing or blocked
driver query left the old value in place. This is the most direct pointer at
the GPU driver as the blocked resource.
