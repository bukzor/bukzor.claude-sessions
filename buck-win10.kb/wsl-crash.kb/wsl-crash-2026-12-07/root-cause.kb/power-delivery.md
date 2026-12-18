---
status: viable
---
# PSU or VRM droop under combined CPU+GPU game load

A "shut down instantly" event in a game fits a PSU protection trip. Two things
weaken it. First, the CPU logged a precise core watchdog MCE, which a
power-rail collapse rarely leaves behind. Second, the measured draw is modest
(CPU ≤37 W + GPU ≤111 W). The PSU model is unknown; it is a CyberPowerPC
prebuilt. The 11-18 GPU TDR (other incident) is also consistent with a power
problem. A boost-off test that stops the crashes would weaken this candidate,
because boost-off barely changes total draw.

**2026-12-18:** the crash came with boost off and lower core voltage. This does
not discriminate the candidate, because boost-off barely changes total draw.
