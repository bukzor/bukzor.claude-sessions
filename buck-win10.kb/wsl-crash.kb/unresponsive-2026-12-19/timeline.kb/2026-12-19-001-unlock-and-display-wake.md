---
at: 2026-12-19T12:29:03-06:00
source: ../evidence.kb/2026-12-19-003-system-and-application-log-12-20-12-45-on-2026-12-19-all-levels.md (Kernel-Power 566, IsolatedUserMode NgcIso); ../evidence.kb/2026-12-19-007-every-windows-event-log-events-written-12-29-05-12-38-58-on-2026-12-19-the-stall-window.md (Kernel-PnP 1010, Audio 65)
confidence: inferred
---
Kernel-Power 566 (session 4 -> 6) and the Windows Hello PIN trustlet start at
12:29:03-04, which reads as an unlock. At 12:29:05-06 an audio endpoint is
surprise-removed and about 25 audio device-state changes follow, which fits a
monitor's DP/HDMI audio coming back as the display wakes.
