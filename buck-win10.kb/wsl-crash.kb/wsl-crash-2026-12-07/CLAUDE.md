# wsl-crash-2026-12-07 -- Investigation kb

On 2026-12-07 buck-win10 (Windows 11 Home, Ryzen 5 3600, ASRock B550AM Gaming,
BIOS P1.40) stopped without warning at about 20:27:47 CST and came back up at
20:42:21. No bugcheck was written. The next boot logged WHEA-Logger 18, a fatal
machine check on bank 5, MciStat 0xbea0000000000108. WSL started at 20:59:03
when the user reopened it. The user first saw this as "WSL crashed". The same
MCE signature caused at least 5 earlier resets (2026-08-01 to 2026-10-27), so
this is a recurring hardware or firmware instability, not a one-off. The
machine recovered after the reboot. The cause is still open.

**Recurrence 2026-12-18 12:12 CST:** the same MCE (bank 5 on APIC 0 and 13,
plus bank 22) occurred during a different game, with boost disabled. That
refuted the boost hypothesis. The LHM sensor recorder had logged nothing
that day. This kb covers both incidents, because they share findings and
candidates.

**Recurrence 2026-12-21 01:29 CST:** the same MCE again (bank 5 on APIC 1,
plus bank 22), again in Abyssal Lapidary. This was the first one recorded with
sensor data. The load was light and steady, and nothing was out of range
(findings.kb/crash-at-low-steady-load.md).

Collections, one per information type:

- `timeline.kb/` -- dated events of the incident; `timeline.md` synthesizes
- `evidence.kb/` -- raw captures; append-only, never rewritten
- `findings.kb/` -- conclusions distilled from evidence, status-tracked
- `root-cause.kb/` -- candidate explanations; `root-cause.md` is the decision point
- `environment.kb/` -- static machine context (topology, resources, monitoring)
- `remediations.kb/` -- prevention/recovery measures and adoption status
- `reports.kb/` -- outbound upstream contributions and posting status
- `todo.kb/` -- next actions, Skill(llm-subtask) conventions

Maintenance:

- New evidence lands as a new dated file in `evidence.kb/`; then update the
  `status`/`evidence` of affected findings and root-cause candidates --
  never edit a capture to match a conclusion.
- When the root cause closes, rewrite `root-cause.md` to state the answer;
  keep `root-cause.kb/` as the record of why alternatives lost.
- Update `last-updated` in `README.md`/`timeline.md` when their content changes.
