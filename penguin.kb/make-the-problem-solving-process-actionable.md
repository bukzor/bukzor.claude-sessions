---
cwd: /home/bukzor/repo/github.com/bukzor.sandbox/sandbox-repo.kb/github.com/bukzor-sandbox/bukzor-tea.git/measure2
session:
  uuid: # chronological; append your uuid when picking this entry up
    - 821bd063-7a28-4284-8d47-348dd46d91ce
    - 25182370-ba54-44c6-9b9a-b57e39677093
    - 459e2660-a621-4476-9b4e-1c0c9b037db2
    - 2ece389f-2113-4fea-becf-db44c1330ee9
  started: 2026-12-13T09:37:09-06:00
  ended: null # set only when no more sessions are expected (~= about to delete this file) -- not "my conversation ended"
---
# Make the Problem-Solving Process Actionable

Turn the claim ledger at `problem-solving-process.kb/` into a working
system for the re-attempt at `measure/`, and keep it working. Two sittings
carry it on, each defined in `.claude/agents/` and started from `cwd`:
`claude --agent sitting-psp-design` (the process) and
`claude --agent sitting-psp-manager` (the problem, with the owner). Each
definition's "Start" says how to find the state of the work; none is kept
here.

This entry lists who sat. The state of the work is derived each time, as
each definition's "Start" says: `ratchet`, the tripwires, the open claims
in `problem-solving-process.kb/`, and `git log`.

A side line this session opened has its own entry:
`scope-inherited-claude-md-to-its-audience.md`.

## Open

State on 2026-12-15, from the disk record (`process-cases.md`, the briefs
in `process-cases.kb/`, `git log` of `measure2/`). The process is tried by
cases of its parts (`uv run cases`), not by end-to-end rounds.

Done: the harness (unit 000), the box `bin/boxed` (001), the ledger
catching up (002), and the deletions (`driver-script.kb/` unit 007,
merged 2026-12-15).

- [ ] Integration unit `process-cases.kb/2026-12-13-003-one-launch-in-the-box.md`
      is in flight, restarted 2026-12-15 after a stall, with the flag
      audit added (step 3: what `--dangerously-skip-permissions` loses
      and whether the box covers it,
      `architecture.kb/skipping-the-permission-check-in-the-box.md`).
      A builder works `bin/boxed`, `packages/ratchet/`, `cases/`.
- [ ] Cases for each failure `process-trials.kb/what-the-failures-share.md`
      predicts, and one or more per requirement with a table of the
      requirements that have none (`process-cases.md`, units two and three).
- [ ] The trust argument: written, one row per attempt to break the
      process (what was attacked, how, what happened), judged by the
      owner (`architecture.kb/what-shows-the-process-trustworthy.md`).
      Until the owner accepts it, the real question
      `q=read-footprint-tells-sides-apart` is not resumed.
- [ ] Bound what the sittings spend (`architecture.kb/spend-counts-every-party.md`);
      the design sitting stays on Fable by the owner's ruling, and counts
      `assistant-to-the-fable` as a party.
- [ ] Task roles and the `Agent` tool: the owner's working stipulation is
      that sub-agents get none; closes on the "too big" and "compose" role
      cases with and without it, after the box lands
      (`architecture.kb/task-roles-and-the-agent-tool.md`).
- [ ] Push `bukzor-tea` after the builder lands; the design sitting pushes.

Not to be continued: round 2 (`trials-2-haiku/`, two uncommitted leftover
paths) and the second set's revisions. The clone
`trash/copies/delete-007` stays (owner: not worth bothering). Manager
sessions 459e2660 and 62e47983 are gone. `assistant-to-the-fable`
(2ece389f, Sonnet) does the design sitting's secondary tasks.
