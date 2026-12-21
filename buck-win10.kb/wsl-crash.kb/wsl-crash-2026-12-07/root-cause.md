# Root cause: open; memory/fabric at XMP is leading, boost is ruled out

**Mechanism (likely):** a fatal AMD machine check. A core's execution-unit
watchdog fires (bank 5, MciStat 0xbea0000000000108), usually with bank 22 on
the uncore, and the machine resets with no bugcheck. See
findings.kb/fatal-mce-ex-watchdog.md.

**Pattern (confirmed):** 17 events since 2026-03-24 (findings.kb/fatal-mce-history-since-march.md); 8 since 2026-08-01, spread across cores
(findings.kb/recurring-mce-across-cores.md). Bank 22 is co-logged in 6 of 8.
The last two (12-18, 12-21) came in Abyssal Lapidary, an Unreal game.

**First crash with sensor data (2026-12-21 01:29):** a light, steady load with
nothing out of range. CPU package was at 24 W, Tctl 59.5 °C, Vcore 1.07 V,
base clock with boost off, and the GPU at 60 W and 70 °C
(findings.kb/crash-at-low-steady-load.md).

**Refuted 2026-12-18:** root-cause.kb/boost-instability-old-agesa.md. A bank-5
crash happened with boost disabled (findings.kb/bank5-crash-with-boost-off.md).

[!DRAFT] 2026-12-21, agent ranking, vetoable (supersedes this morning's
XMP-leading draft, which misread bank 22): **no leader.** Every machine check
originates in a core unit: the execution-unit watchdog (bank 5) or, once, the
decode unit's microcode patch RAM (bank 3). Bank 22 is the I/O hub reporting
the halt (findings.kb/mca-blocks-decoded.md). The full history
(findings.kb/fatal-mce-history-since-march.md: 17 since March) adds two
patterns that pull opposite ways: all 8 decode-unit faults are on core 0
(for degraded-cpu), and every two-core watchdog pairs one core from each CCX
(for a shared path beyond the CCX: fabric, memory, I/O die). **Viable:**
root-cause.kb/degraded-cpu.md, old AGESA (the BIOS update), and
root-cause.kb/memory-or-fabric-xmp.md. **Disfavored:**
root-cause.kb/power-delivery.md (about 85 W combined at the crash) and
root-cause.kb/zen2-idle-or-power-instability.md.

**Caveat on "game sessions" ([!@bukzor] 2026-12-18):** the machine is
rarely on except for gaming, so the correlation with game sessions is close
to the base rate. It says little about the trigger.

> [!@bukzor] 2026-12-18: "[the BIOS update is] strictly after we get proper
> diagnostics." Earlier the same day: "I don't plan to modify anything till
> such time."

**The diagnostics gate is met** (2026-12-21): the guarded recorder logged
through a crash. 1 s sensors cannot discriminate further; only a change of
settings can.

[!DRAFT] 2026-12-21, vetoable: **the BIOS update first**, then XMP off, one
per interval. It is the likeliest single fix for core-unit faults on this
generation (AGESA from 2020-02), and a patch-RAM parity error points at the
microcode path the update replaces. Restore XMP by hand after the flash so
that only the firmware changes. Record the settings first
(todo.kb/read-bios-settings.md). See todo.kb/choose-next-knob.md.
