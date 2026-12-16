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

Turn the ledger at `problem-solving-process.kb/` into a working system for
the re-attempt at `measure/`. Two sittings, defined in `.claude/agents/`,
started from `cwd`: `sitting-psp-design` (the process) and
`sitting-psp-manager` (the problem, with the owner).

State at 2026-12-16 16:30 (design sitting 25182370). Re-entry: `design.md`
"Re-entry"; `overview.md` (its status table is stale on mutation passes:
reports for box, record, drive sit on disk uncommitted).

Packages are cut along deliverables (box, record, carry, launch, drive,
tripwires); every worker is launched boxed. A sitting's units go by
`uv run unit units/NAME ...` (`deliverables/launch.md`), not the Agent
tool, except for work outside measure2. No deliverable is marked
delivered; the owner has tried no try-it page.

## Open

- [ ] Unit `units/2026-12-16-protocol-follows-the-launch`: brief staged; no
      `report.md` at 16:30, so check before launching. Rewrites
      `driver-script.kb/CLAUDE.md`, adds `units/CLAUDE.md`, updates the
      design sitting's definition and `overview.md`. Review its patch.
- [ ] One test is flaky (1 failure in 2 full runs on 2026-12-16); five
      reruns' output in repo-root `trash/flake-031/`. Find it; fix by a unit.
- [ ] Design unit, not yet briefed: replace the per-run copy and lent git
      directory with the memory layer plus givens as plain files. Overturns
      `what-writes-the-tree/judge-in-the-binds.md` and
      `what-a-run-can-see/givens-as-plain-files.md`; add "no residue on the
      host" as a requirement.
- [ ] Trust work per deliverable, each by `uv run unit`: mutation pass on
      `packages/drive` and `packages/launch` (box, record, carry done); one
      attack by a non-builder each; then the argument in `process-trust.md`.
- [ ] Check the owner's 2026-12-16 principles are each a ledger claim with
      the quote: avoid creating things that need deletion; do not lean on
      instruction where a mechanism can hold; unconditional policy over
      conditional for weak models; a cost is measured before it is stated.
- [ ] Found by unit 030, none fixed: a worker blocked in one long tool call
      gets no reminders; a host edit to a file the worker also changed
      makes its patch refused whole; one git-store entry appeared during
      the box unit, untraced (36690 to 36691).

## Waits on the owner

- [ ] Try `deliverables/{box,record,carry,launch}.md`.
- [ ] Rule on login token readable plus open network in the box
      (`skipping-the-permission-check-in-the-box.md`).
- [ ] Set reminder levels and wording (`packages/launch/src/launch/bounds.yaml`).
- [ ] Three stale rows in `questions/tripwires.yaml`.
- [ ] About 840 MiB of other sessions' directories in repo-root `trash/`.

## Do not

- Write under `~/.local/state/git-localhost-store/`: session `prune-git-store`
  owns its cleanup (`prune-orphans-from-git-localhost-store.md`, beside this).
- Put a clone of the repository in any brief.
- Read `measure/` or repo-root `trash/process-trust/`.

Spend: about $66 counted of the $120 generic cap; the disk excursion is
excluded by the owner's ruling. Peer `assistant-to-the-fable` (2ece389f)
does the design sitting's side tasks. Untracked `result.json` and
`trials-2-haiku/` are round 2's, not mine to commit. Push `bukzor-tea`
from the design sitting.
