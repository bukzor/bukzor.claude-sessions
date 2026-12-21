---
status: disfavored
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

**2026-12-21, disfavored:** the first crash with sensor data came at about
85 W combined CPU+GPU draw (24 W package), with no voltage sag in the 1 s
rows (../findings.kb/crash-at-low-steady-load.md). A PSU trip at that load
would need a badly failing unit, and a PSU trip rarely leaves a core
watchdog MCE. Not killed: 1 s sampling cannot see a millisecond VRM droop.
