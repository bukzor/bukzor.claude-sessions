# Root cause: open; memory/fabric at XMP is leading, boost is ruled out

**Mechanism (likely):** a fatal AMD machine check. A core's execution-unit
watchdog fires (bank 5, MciStat 0xbea0000000000108), usually with bank 22 on
the uncore, and the machine resets with no bugcheck. See
findings.kb/fatal-mce-ex-watchdog.md.

**Pattern (confirmed):** 8 events since 2026-08-01, spread across cores
(findings.kb/recurring-mce-across-cores.md). Bank 22 is co-logged in 6 of 8.
The last two (12-18, 12-21) came in Abyssal Lapidary, an Unreal game.

**First crash with sensor data (2026-12-21 01:29):** a light, steady load with
nothing out of range. CPU package was at 24 W, Tctl 59.5 °C, Vcore 1.07 V,
base clock with boost off, and the GPU at 60 W and 70 °C
(findings.kb/crash-at-low-steady-load.md).

**Refuted 2026-12-18:** root-cause.kb/boost-instability-old-agesa.md. A bank-5
crash happened with boost disabled (findings.kb/bank5-crash-with-boost-off.md).

[!DRAFT] 2026-12-21, agent ranking, vetoable:
**Leading:** root-cause.kb/memory-or-fabric-xmp.md. Bank 22 is the most
consistent co-signal, and the fabric runs at XMP speed whatever the core load
or boost. The low-load crash weakens the other candidates but not this one.
**Viable:** root-cause.kb/degraded-cpu.md, and old AGESA in general (the BIOS
update). **Disfavored:** root-cause.kb/power-delivery.md (about 85 W
combined at the crash) and root-cause.kb/zen2-idle-or-power-instability.md.

**Caveat on "game sessions" ([!@bukzor] 2026-12-18):** the machine is
rarely on except for gaming, so the correlation with game sessions is close
to the base rate. It says little about the trigger.

> [!@bukzor] 2026-12-18: "[the BIOS update is] strictly after we get proper
> diagnostics." Earlier the same day: "I don't plan to modify anything till
> such time."

**The diagnostics gate is met** (2026-12-21): the guarded recorder logged
through a crash. 1 s sensors cannot discriminate further; only a change of
settings can.

[!DRAFT] 2026-12-21, revises 913f3b81's 12-18 order (BIOS first, then XMP
off), vetoable: **XMP off first**, then the BIOS update. Reason: memory/fabric
is now leading, and XMP off is one reversible knob that tests it directly. The
BIOS flash changes AGESA *and* resets XMP, which is two knobs at once unless
XMP is restored by hand. Record the settings first either way
(todo.kb/read-bios-settings.md). At about 1 crash per 10-18 days, 6 crash-free
weeks would support the XMP candidate at about 90-95%. A bank-5 crash with
XMP off kills it. See todo.kb/choose-next-knob.md.
