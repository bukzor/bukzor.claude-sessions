---
status: weak
evidence:
  - "Steam C:\\Program Files (x86)\\Steam\\logs\\gameprocess_log.txt: last AppID 1422450 event before each unexpected boot"
  - "user report 2026-12-08: mid-match in Deadlock, instant shutdown"
  - ../evidence.kb/2026-12-18-015-steam-gameprocess-log-tail-deadlock-1422450-session-around-crash.md
  - ../evidence.kb/2026-12-21-002-steam-gameprocess-log-2026-12-20-21-tail-around-the-reset.md
---
# The bank-5 crashes happen during game sessions (Deadlock, and on 12-18 another game)

For each unexpected boot, this is the last Deadlock process event logged before it:

| boot | WHEA | last Deadlock event before |
|---|---|---|
| 08-01 17:11 | bank 3+22 | exited 17:09:40 (2 min before) |
| 09-02 05:01 | none | started 09-01 16:54, no exit |
| 09-13 10:23 | bank 5 x2 +22 | started 09-11 15:43, no exit (2 days, suspect) |
| 09-29 16:19 | bank 3+22 | exited 15:41:41 (not running) |
| 10-05 16:08 | bank 5 x2 +22 | started 13:54:56, no exit |
| 10-08 22:58 | none | started 18:27:02, no exit |
| 10-27 20:14 | bank 5 x2 | started 15:21:12, no exit |
| 10-31 00:04 | none | started 10-30 18:51:04, no exit |
| 12-07 20:42 | bank 5 | started 17:31:24, no exit; user confirms mid-match |
| 12-18 12:12 | bank 5 x2 +22 | not Deadlock: Abyssal Lapidary (UE, 3797790) started 08:25:01, no exit |
| 12-21 01:30 | bank 5 +22 | Abyssal Lapidary started 12-20 19:30:05, no exit; user confirms playing |

"No exit" means Steam was still tracking the process. Every bank-5 event with
a plausible window falls inside a game session. Both bank-3 events fall
outside one. The two may be different faults. Status is `likely`: a missing
exit record only implies the game was running.

**2026-12-18:** the newest bank-5 crash came while a different game was
running, Abyssal Lapidary (Unreal Engine). So the trigger is game sessions in
general, not Deadlock in particular. Boost was off at the time
(./bank5-crash-with-boost-off.md).

**2026-12-18, demoted to weak** ([!@bukzor] sensatim: "This machine being on,
at all, is highly correlated with 'during game session'"). The machine is
seldom on outside games, so this correlation is near the base rate and
doesn't pick out a trigger.
