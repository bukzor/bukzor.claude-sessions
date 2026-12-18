---
status: refuted
---
# Cores fail during boost under bursty game load; AGESA 1.0.0.4's boost tuning or a marginal CPU

Under game load the cores sit in light-threaded boost, and the fatal error is a
core watchdog timeout on varying cores. The firmware is the earliest
Matisse-era AGESA. Later AGESAs (1.0.0.3ABBA onward and the 1.2.0.x series)
reworked boost and voltage behaviour. The BIOS update and this hypothesis are
the same lever.

Discriminating test (in Windows, reversible): disable boost through the power
plan (PERFBOOSTMODE=0), capping at the 3.6 GHz base. If bank-5 crashes stop
for several game-heavy weeks while boost is off, this is confirmed. Cost:
about 10-15% lower single-thread clocks in game.
Kill: a bank-5 crash with boost disabled.

**2026-12-18, refuted:** the kill condition was met. A bank-5 crash
(APIC 0 and 13, with bank 22) occurred with PERFBOOSTMODE=0
(../findings.kb/bank5-crash-with-boost-off.md). Boost is not required for the
fault. Old AGESA is still a suspect, because the BIOS update fixes more than
boost. That question now belongs to the remaining candidates and to
../remediations.kb/update-bios.md.
