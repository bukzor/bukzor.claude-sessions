---
status: leading
---
# AMD display driver (RX 5600 XT, amdkmdag 32.0.21043.5001) wedged without TDR recovery

It fits: input and cursor freeze while the kernel lives on, the sampler's
GPU query blocks (it polls the AMD driver every pass), the overlay UI can't
present, and GPU load reads stale. It persisted after the game exited. Against
it: a hung GPU normally trips TDR within 2 s and logs 4101 or a 141 live dump.
Neither appears. A driver deadlocked on a CPU-side lock, rather than a hung GPU
engine, would evade TDR. Navi 10 is notorious for this class of hang. **Confirm:**
a kernel dump taken during the next stall shows threads blocked in
dxgkrnl/amdkmdag, or per-engine GPU counters stuck. **Kill:** the dump shows the
blocked threads waiting elsewhere.
