---
status: likely
evidence:
  - ../evidence.kb/2026-12-07-001-crash-marker-events-6008-41-whea-18-1001-full-xml.md
  - "web: identical bank-5/0xbea0000000000108 reports on Ryzen 3000/5000 (elevenforum t/47945, overclock.net t/1815767, github nanasess/home-manager#245)"
---
# The reset was a fatal CPU machine check: an execution-unit watchdog timeout

WHEA 18: ErrorSource 3 (MCE), ApicId 4, MCABank 5, MciStat
0xbea0000000000108. Decoded per AMD SMCA: VAL, UC, EN, MiscV, AddrV, PCC, and
TCC are set, so the error is uncorrected and the processor context is corrupt.
That is fatal, and the firmware resets the machine without a bugcheck. This
explains why Kernel-Power 41 has BugcheckCode 0. On Zen, bank 5 is the EX
(execution) unit, and extended error code 0 there means "Watchdog Timeout": a
core stopped retiring instructions. Windows labels this "Cache Hierarchy Error",
but that is a generic mapping. Status is `likely` and not `confirmed`
because the bank-to-unit and code decode comes from memory of the Linux
mce_amd tables, not from a source read during this session.
