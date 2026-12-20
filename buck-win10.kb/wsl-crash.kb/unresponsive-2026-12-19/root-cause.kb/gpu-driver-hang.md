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

**2026-12-20, the user's account (../findings.kb/input-path-stalled-game-kept-rendering.md)
fits this candidate and narrows the mechanism.** The GPU kept rendering the game,
so the GPU engine wasn't hung. What stalled is a CPU-side lock in
dxgkrnl/amdkmdag. Proposed chain, agent reasoning from Windows internals and
not verified: the RIT moves the hardware cursor synchronously, through win32k
into the display driver's set-pointer-position call. If that call waits on the
contended lock, the RIT blocks, and with it every mouse and keyboard event,
Num Lock LED included. The game's presents and the sampler's GPU queries
queue on the same lock and get through intermittently. Leaving the game's
full-screen presentation for the secure desktop would relieve the contention,
which matches Ctrl+Alt+Del being responsive. Still unexplained: why quitting
the game didn't clear it.
