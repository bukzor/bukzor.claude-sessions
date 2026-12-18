---
status: proposed
requires-sudo: true
---
# Update the B550AM Gaming BIOS from P1.40 to the current release

This is the cheapest high-yield step. It brings years of AGESA fixes for Zen 2
stability. It runs from the UEFI flash utility, and the user must do it at
the console.

**2026-12-08:** the B550AM Gaming is a CyberPowerPC OEM board (MB-478-101).
ASRock does not host its BIOS, and retail ASRock images may be rejected or may
brick it. CyberPowerPC's driver site lists, under Motherboards > MB-478-101
B550AM GAMING > BIOS: 1.20 (2019-10-16), 1.40 (2020-02-04, installed),
1.60 (2021-05-11), and "2" (2022-08-30). The newest is B55AMG_2.zip.
https://www.cyberpowerinc.com/drivers/?dir=Motherboards%2FMB-478-101+B550AM+GAMING%2FBIOS
Flash procedure: https://support.cyberpowerpc.com/hc/en-us/articles/360013965914-BIOS-Updates
Each flash resets BIOS settings, so photograph them first (../todo.kb/read-bios-settings.md).
