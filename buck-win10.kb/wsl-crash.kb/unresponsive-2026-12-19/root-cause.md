# Root cause: open; a GPU-driver hang is leading, and the mechanism is not yet captured

**Question:** what call blocked for about 85 s at a time, from 13 s after a
game launch until the hard reset, while the kernel scheduler and event log
kept running (findings.kb/sampler-stalled-85s.md, findings.kb/os-core-alive.md)?

**Leading:** root-cause.kb/gpu-driver-hang.md. The stale GPU-load reading and
the starved overlay UI point at the AMD driver. No TDR fired.
**Viable:** root-cause.kb/shared-hardware-instability.md. **Disfavored:**
root-cause.kb/other-kernel-contention.md and
root-cause.kb/stalled-low-level-input-hook.md, both by the user's account
(findings.kb/input-path-stalled-game-kept-rendering.md): the game kept
rendering, and the secure desktop was responsive. **Refuted:**
root-cause.kb/resource-exhaustion.md. The sibling incident's MCE reset is not
this event (findings.kb/no-mce-no-tdr.md).

**Why open:** nothing recorded what blocked (findings.kb/monitoring-blind-to-which-call.md).
The next stall decides it if remediations.kb/manual-dump-on-hang.md is in
place: one kernel dump taken during a stall names the blocked threads.
