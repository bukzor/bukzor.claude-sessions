---
status: disfavored
---
# A DPC/interrupt storm or a non-GPU device lock (SuperIO/SMBus, USB, storage)

The sampler also touches SuperIO, the SMU, and SMART on two drives through
kernel drivers. A stall in any of them, or a long-running DPC on the core
servicing input, would produce the same row gaps and laggy cursor. This does
not explain the stale GPU load or the overlay's missing frames. **Discriminator:**
the 1 s perf-counter log of per-CPU % DPC Time and % Interrupt Time
(../remediations.kb/perf-counter-log.md), or a kernel dump.

**2026-12-20, disfavored:** a DPC/interrupt storm or a stuck USB/HID path would
stall the secure desktop as well. Its input crosses the same controller,
drivers and CPUs. Yet the secure desktop was fully responsive
(../findings.kb/input-path-stalled-game-kept-rendering.md). The audio
dropouts still fit, so the perf log's % DPC Time settles it.
