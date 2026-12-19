---
status: confirmed
evidence: [../evidence.kb/2026-12-19-001-lhm-2026-12-19-key-sensors-every-15-s-11-45-to-end-of-pre-reset-rows-cpu-ram-vram-gpu-disk-temps.md, ../evidence.kb/2026-12-19-002-lhm-2026-12-19-every-row-12-28-50-to-last-pre-reset-row-cpu-ram-commit-gpu-mem-disk.md]
---
# No memory, commit, disk, or thermal pressure

At worst: RAM 8.6/15.9 GB, commit 15.4/42 GB, GPU memory 2.96/6 GB, NVMe
activity under 1% in the stalled rows, Tctl 52 C, GPU hotspot 59 C. CPU total
averaged 11-60% over each long interval, so no saturation (the averages could
hide a short burst, but not 9 minutes of one).
