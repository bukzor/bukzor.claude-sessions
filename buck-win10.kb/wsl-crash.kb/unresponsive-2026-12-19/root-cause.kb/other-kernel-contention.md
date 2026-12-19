---
status: viable
---
# A DPC/interrupt storm or a non-GPU device lock (SuperIO/SMBus, USB, storage)

The sampler also touches SuperIO, the SMU, and SMART on two drives through
kernel drivers. A stall in any of them, or a long-running DPC on the core
servicing input, would produce the same row gaps and laggy cursor. This does
not explain the stale GPU load or the overlay's missing frames. **Discriminator:**
the 1 s perf-counter log of per-CPU % DPC Time and % Interrupt Time
(../remediations.kb/perf-counter-log.md), or a kernel dump.
