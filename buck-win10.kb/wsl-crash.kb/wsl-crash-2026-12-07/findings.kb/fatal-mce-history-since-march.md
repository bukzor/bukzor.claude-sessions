---
status: confirmed
evidence:
  - ../evidence.kb/2026-12-21-007-kernel-whea-errors-archive-decoded-every-fatal-machine-check-since-2026-03-24.md
---
# 17 fatal machine-check resets since 2026-03-24, in two families

The Microsoft-Windows-Kernel-WHEA/Errors channel keeps every fatal error's
CPER record from 2026-03-24 on (its Operational sibling starts 03-03,
apparently the OS install, so none is missing before 03-24). The System log,
which this kb used until now, only reaches back to 08-09. Archived in
`C:\Users\worki\AppData\Local\crash-recorder\whea-errors.jsonl`.

- **Decode-unit family (8):** bank 3, "Patch RAM sequencer parity error"
  (the patch RAM holds the loaded microcode), every time on APIC 0 or 1, the
  two threads of physical core 0: 03-24, 04-08, 05-16, 05-20, 05-22, 07-06,
  08-01, 09-29. None since 09-29.
- **Execution-unit family (9):** bank 5, "Watchdog Timeout error": 04-26,
  05-11, 07-24, 09-13, 10-05, 10-27, 12-07, 12-18, 12-21. Seven of them hit
  two cores at once, and in all 7 the two are on different CCXs (APIC 0-5
  and 8-13; a 3600 has 3 of 4 cores enabled per CCX, and APIC 6-9 and 14-15
  never appear). Chance of 7 of 7 cross-CCX pairs, if the pair were random:
  about 3% (0.6^7).
- Bank 22 (the I/O hub's "SDP ErrEvent") accompanies 13 of the 17.
- Rate: 17 in 272 days, about 1 per 16 days, clustered (05-11 to 05-22: 4
  events; June and November: none). No trend, which withdraws the
  "possibly rising rate" note in ./recurring-mce-across-cores.md.
- Microcode is 0x08701013, the BIOS's own (Windows loaded none). It has not
  changed, so it does not explain why the decode-unit family stopped after
  09-29.
