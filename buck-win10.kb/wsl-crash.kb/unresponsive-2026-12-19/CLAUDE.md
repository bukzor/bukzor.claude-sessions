# unresponsive-2026-12-19 -- Investigation kb

On 2026-12-19 buck-win10 (RX 5600 XT, Ryzen 5 3600) became nearly
unresponsive at 12:29:25 CST, 13 s after Abyssal Lapidary launched and 22 s
after an unlock/display wake. For about 9 minutes the cursor and display
barely responded. The user quit the game (it exited at 12:36:05), but that did
not help, and they forced a power-off at about 12:38. The 1 s LHM sampler took
about 85 s per row the whole time, and its GPU-load reading froze at 83.0. Yet
scheduled tasks and event logging stayed on time, and no WHEA error, TDR or
watchdog dump was logged. So this is a live kernel-resource hang, most likely
the AMD display driver. It is not the MCE reset of the sibling incident
../wsl-crash-2026-12-07/. Nothing recorded *what* blocked. The remediations
are a diagnostics plan, so that the next freeze gets diagnosed.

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
