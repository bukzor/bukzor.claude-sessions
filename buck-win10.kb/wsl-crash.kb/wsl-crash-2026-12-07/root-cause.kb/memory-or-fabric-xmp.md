---
status: viable
---
# Memory / Infinity Fabric instability at XMP 3000

The uncore bank 22 is co-logged in 4 of 6 events. That fits a fabric-side
stall that times out cores. Test: run with XMP off (JEDEC 2133/2400) for the
next interval, or run TestMem5 / Karhu.

**2026-12-21:** bank 22 again (6 of 8). The fabric and memory ran at a
constant 1500/1500 MHz (XMP 3000, 1:1) and SoC voltage at 1.081 V up to the
last row (../findings.kb/crash-at-low-steady-load.md). Of the candidates, this
is the one the low-load, low-core-voltage crash does not weaken: the fabric
runs at XMP speed regardless of core load or boost.

**2026-12-21, later: back to viable.** Bank 22 is the I/O hub reporting the
halt, not a fabric or memory error (../findings.kb/mca-blocks-decoded.md), so
it does not support this candidate. No memory-controller, L3 or fabric bank
has ever logged, which weighs mildly against memory errors; it does not
exclude fabric timing that shows up only as a stalled core.
