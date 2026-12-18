# Root cause: open; the mechanism is known, boost is ruled out

**Mechanism (likely):** a fatal AMD machine check. A core's execution-unit
watchdog fires (bank 5, MciStat 0xbea0000000000108), usually with bank 22 on
the uncore, and the machine resets with no bugcheck. See
findings.kb/fatal-mce-ex-watchdog.md.

**Pattern (confirmed):** 7 events since 2026-08-01, spread across cores
(findings.kb/recurring-mce-across-cores.md), all bank-5 ones during game
sessions. The latest, on 2026-12-18 12:12, came in a non-Deadlock Unreal
game (findings.kb/crashes-during-game-sessions.md).

**Refuted 2026-12-18:** root-cause.kb/boost-instability-old-agesa.md. The
bank-5 crash happened with boost disabled (findings.kb/bank5-crash-with-boost-off.md).

**Viable, no leader:** memory or fabric at XMP (bank 22 is now co-logged in
5 of 7 events), power delivery, a degraded CPU, and old AGESA in general (the
BIOS update). **Disfavored:** idle-state instability. The user was
playing on 12-18 and saw an instant black screen with no stall first.

**Caveat on "game sessions" ([!@bukzor] 2026-12-18):** the machine is
rarely on except for gaming, so the correlation with game sessions is close
to the base rate. It says little about the trigger.

**Blind spot:** the sensor recorder logged nothing for this crash
(findings.kb/lhm-recorder-blind-after-resume.md). Fix it before the next test
interval, or that interval will yield no sensor data either.

**Next discriminating step:** none until a crash is captured with sensor data.

> [!@bukzor] 2026-12-18: "[the BIOS update is] strictly after we get proper
> diagnostics." Earlier the same day: "I don't plan to modify anything till
> such time."

[!DRAFT] 2026-12-18, 913f3b81, the reading: no settings change until the
guarded recorder has logged through a crash. After that, one knob per
interval: the BIOS update (it also resets XMP to off by default, so record the
settings first: todo.kb/read-bios-settings.md), then XMP off.
