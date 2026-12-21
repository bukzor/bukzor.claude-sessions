---
status: confirmed
evidence:
  - ../evidence.kb/2026-12-07-002-history-of-crash-marker-events-across-retained-system-log.md
---
# The same fatal MCE has reset this machine 6 times since August, on many cores

The System log is retained from 2026-07-29. Unexpected resets with WHEA 18:
08-01 17:11 (bank 3 + bank 22), 09-13 10:24 (bank 5 on APIC 13 and 3, plus
bank 22), 09-29 16:20 (bank 3 + 22), 10-05 16:08 (bank 5 on APIC 13 and 4,
plus 22), 10-27 20:14 (bank 5 on APIC 10 and 1), 12-07 20:27 (bank 5 on
APIC 4). The bank-5 status word is identical every time.

Six different logical CPUs (APIC 0/1, 3, 4, 10, 13) are involved, and several
events fire on two cores at once. That points away from a single bad core and
toward something shared: core voltage/power delivery, idle-state transitions,
Infinity Fabric/memory, or firmware (AGESA).

There are also unexpected resets without WHEA (Kernel-Power 41, no power
button) on 09-02, 10-08, and 10-31. Their cause is unknown, but they are
consistent with the same fault. This is the "WHEA 124 history" noted in
../../../deadlock-game-crashes.kb/deadlock-crash-2026-11-18/findings.kb/recurring-instability.md.

**2026-12-18:** a 7th event occurred at 12:12. It hit bank 5 on APIC 0 and 13
(13 again), plus bank 22, with the same status words
(../evidence.kb/2026-12-18-001-history-of-crash-marker-events-across-retained-system-log-2026-12-18.md).
The System log's oldest event is now 08-09, so the 08-01 event has rotated out
of the live log; it survives only in the 12-07 capture. Kernel-Power 41 without
WHEA also appeared on 11-01, 11-18, and 11-24. Those have power-button
timestamps, so they may be the user's hard resets of hangs.

**2026-12-21:** an 8th event at 01:29. It hit bank 5 on APIC 1, plus bank 22,
with the same status words
(../evidence.kb/2026-12-21-005-crash-marker-events-across-retained-system-log.md).
Bank 22 is now co-logged in 6 of 8 events. Two bank-5 resets in the 13 days
since 12-08 against the earlier ~1 per 18 days: consistent with a rising
rate, but not significant (P≈0.16 at the old rate).

**2026-12-21, later:** superseded by ./fatal-mce-history-since-march.md,
which counts 17 events since 2026-03-24 from the Kernel-WHEA channel and
finds no rising rate.
