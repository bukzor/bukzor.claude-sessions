---
status: confirmed
evidence:
  - ../evidence.kb/2026-12-21-008-fatal-mce-resets-per-awake-hour-boost-on-vs-off-exposure-from-2026-08-09.md
  - ../evidence.kb/2026-12-21-009-share-of-awake-time-in-a-steam-game-vs-share-of-unexpected-stops-in-game-since-2026-08-09.md
---
# Awake 95% of the time, a game running half of it; the resets lean in-game

From the System log's power events (`crash-exposure`, since 2026-08-09) and
Steam's game-process log:

- **Awake 3057 h of about 3200** (idle sleep on AC is set to never; 69
  sleeps, 41 shutdowns, 14 unexpected stops). A Steam game was running (not
  necessarily played) for 1476 h, 48% of awake time.
- **Unexpected stops in-game: 11 of 14** (P = 0.02 if stops ignored games).
  Fatal-MCE resets alone: 6 of 7 (P ≈ 0.05). The non-MCE ones include the
  power-button resets of hangs.
- **Rate:** 7 fatal-MCE resets in 3057 awake h, 1 per ~440 h. Boost on
  (to 2026-12-08 21:55): 1 per 553 h (5); boost off: 1 per 146 h (2; P ≈
  0.10 at the old rate, so no evidence boost-off made it worse).
- **Planning:** a setting that cured the fault would show as no reset in
  about 1300 awake h (8 weeks at this duty cycle) at 95%.

[!DRAFT] 2026-12-21, vetoable: this contradicts the premise of the
[!@bukzor] 2026-12-18 caveat in ../root-cause.md ("rarely on except for
gaming"). The machine is nearly always on, so being in-game is informative,
moderately (P 0.02-0.05). The ruling stands until revisited; this finding is
for that revisit.
