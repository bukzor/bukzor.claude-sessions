---
status: confirmed
evidence: [../evidence.kb/2026-12-19-013-steam-gameprocess-log-abyssal-lapidary-3797790-sessions-since-2026-12-17.md, ../evidence.kb/2026-12-19-003-system-and-application-log-12-20-12-45-on-2026-12-19-all-levels.md, ../evidence.kb/2026-12-19-007-every-windows-event-log-events-written-12-29-05-12-38-58-on-2026-12-19-the-stall-window.md]
---
# The stall began 22 s after an unlock/display wake and 13 s after a game launch

The same game ran sessions of 2-8 h on 12-17 and 12-18 without a stall, so
launching it is not a reliable trigger. Whether the pairing with display wake
matters (GPU leaving a low-power state, display re-enumeration with the Parsec
virtual display adapter present) is open. Only one sample exists.
