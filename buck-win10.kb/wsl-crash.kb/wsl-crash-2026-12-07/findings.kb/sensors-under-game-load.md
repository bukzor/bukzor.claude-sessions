---
status: confirmed
evidence:
  - "LHM fragments 2026-12-08 16:33-21:50 (1897 rows), %LOCALAPPDATA%\\Microsoft\\WinGet\\Packages\\LibreHardwareMonitor.*\\fragments-2026-12-08\\"
---
# During ~5 h of Deadlock on 2026-12-08, nothing thermal or electrical stood out

Tctl max 79.75 °C (median 69.5; idle-disable was on until ~21:46). CPU package
power max 37 W, CPU total load max 73% (median 26%), and the busiest core max
94%. GPU (RX 5600 XT) package max 111 W, edge/hotspot max 68/69 °C. The
board's Vcore (NCT6796D) ranges 1.06-1.46 V, median 1.33 V.

The SVI2 core and SoC both read exactly 1.55 V in 48 rows, always together,
while the board's Vcore reads a steady ~1.33 V. That is a known SVI2 telemetry
misread, not real voltage. Ignore it.

The game is a light-to-moderate, bursty CPU load. The cores spend most of
their time in single-thread boost (about 4.0-4.2 GHz at about 1.3-1.45 V).
That is where a marginal core or an early-AGESA boost curve fails.
Thermals are ruled out for this session only.
