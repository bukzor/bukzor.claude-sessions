---
status: confirmed
evidence:
  - ../evidence.kb/2026-12-21-006-crash-index-over-the-crash-recorder-depository-every-retained-unexpected-reboot-decoded-machine-checks-games-settings.md
---
# Decoded, every machine check comes from a core unit; bank 22 is the I/O hub, as messenger

The bank number is a slot; the IPID register in each WHEA record's CPER data
names the block (decoder: `~/lib/wsl-only/crash-recorder/crash_mca_decode.py`,
tables from Linux v6.6). Across all 8 retained MCE resets:

- **bank 5 = execution unit, "Watchdog Timeout error"**, on 6 different cores
  (APIC 0, 1, 3, 4, 10, 13), identical status and flags every time.
- **bank 3 = decode unit, "Patch RAM sequencer parity error"** (09-29 only,
  APIC 0, overflow set; 08-01's bank 3 has rotated out of the log). Patch
  RAM holds the loaded microcode.
- **bank 22 = NBIO (the I/O hub), "SDP ErrEvent error"**, always the same
  instance, always reported via APIC 0, never alone (6 of 8, beside bank 5 or
  bank 3). The code means the hub *received* an error event over its
  data-fabric port, which fits the fabric-wide halt that follows any fatal
  error. It reports the crash; it doesn't originate it.
- **Never seen:** memory controller (UMC), L3, data fabric (CS/PIE).

Correction 2026-12-21: earlier text here and in root-cause.kb read bank 22 as
a fabric or memory signal; that reading is withdrawn.
