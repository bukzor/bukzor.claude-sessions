---
status: confirmed
evidence:
  - ../evidence.kb/2026-12-07-003-cpu-motherboard-bios-identity.md
---
# BIOS is P1.40, dated 2020-01-08; memory runs its XMP 3000 profile

Ryzen 5 3600 (CPUID 00870F10, Zen 2 Matisse) on an ASRock B550AM Gaming
running BIOS P1.40 (release date 2020-01-08). That is roughly the earliest
AGESA for this platform, and many Zen 2 stability fixes came after it. The
2x8 GB A-DATA DDR4 runs at ConfiguredClockSpeed 3000, so XMP is enabled.
Whether PBO or an undervolt is active, and how Power Supply Idle Control is
set, is not visible from Windows.

**Update 2026-12-08:** the user's HWiNFO 7.42 report from 2026-02-24
(`C:\Users\worki\OneDrive\Desktop\tools\hardware\hwinfo64.BUCK-WIN10.txt`) says
**AGESA Combo-AM4 1.0.0.4**, BIOS date 01/09/2020. PPT/TDC/EDC equal the fused
values (88 W / 60 A / 90 A) and the boost limit is the stock 4.2 GHz, so PBO
was **off** in February. AMD Ryzen Master 2.14 is installed, but no evidence
says it changed anything.
