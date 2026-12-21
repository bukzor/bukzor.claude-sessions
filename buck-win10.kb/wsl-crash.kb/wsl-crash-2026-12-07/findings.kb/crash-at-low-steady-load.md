---
status: confirmed
evidence:
  - ../evidence.kb/2026-12-21-000-lhm-2026-12-21-every-row-01-27-26-to-last-pre-reset-row-cpu-load-power-temps-voltages-tdc-edc-clocks-ram-gpu.md
  - ../evidence.kb/2026-12-21-001-lhm-2026-12-21-every-30-s-00-00-to-01-29-26-same-columns.md
---
# The 2026-12-21 bank-5 crash came at a light, steady load, with nothing out of range

This is the first MCE reset recorded with sensor data (1 s rows, no gaps,
through 01:29:26). The final second looks like the 90 minutes before it:

| sensor | last row | 00:00-01:29 range |
|---|---|---|
| CPU total / busiest core load | 29% / 74% | 15-47% / 46-90% |
| CPU package power | 23.8 W | 22.6-26.7 W |
| Tctl / CCD1 / SoC temp | 59.5 / 60.5 / 55.0 °C | max 62 / 66 / 58 °C |
| Vcore (SVI2 / board) | 1.075 / 1.072 V | 1.056-1.081 V |
| SoC voltage | 1.081 V | 1.081-1.087 V |
| core clocks | 3540 MHz all cores (boost off) | 3515-3568 |
| FCLK / MCLK | 1500 / 1500 MHz (XMP 3000, 1:1) | constant |
| RAM used | 46% | 42-48% |
| GPU power / core temp / hotspot / load | 60 W / 70 / 70 °C / 32% | max 120 W / 77 / 80 °C / 86% |

So, at 1 s resolution: no thermal excursion, no load spike, no voltage sag.
CPU and GPU together drew about 85 W. The core was at its *lowest*
voltage and clock regime (boost off), unlike the 4.0-4.2 GHz at 1.3-1.45 V
seen under Deadlock with boost on (./sensors-under-game-load.md).

Limit: 1 s sampling cannot see millisecond transients (VRM droop, a sudden
spike), and MCEs need no sensor-visible precursor.
