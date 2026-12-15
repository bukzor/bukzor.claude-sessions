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
`claude --agent sitting-psp-manager` (the problem, with the owner).
State on 2026-12-15 afternoon (session 25182370 still at work). Re-entry:
`problem-solving-process.kb/design.md` "Re-entry". The plan and its dated
section "The cut into deliverables": `process-trust.md`; briefs and their
"Report" sections: `process-trust.kb/2026-12-15-0NN-*.md`.

Pointers for what is done (one line each; the reports hold the numbers):
units 010 to 016 and 021 are built and merged (reports in their briefs);
015 restated the attacks as claims; 017 scored the seeds against the fixed
suite, 0 of 13 expressible caught by an attack (`process-trust.kb/seeds-2.md`);
018 and 019 made `deliverables/box.md` and `deliverables/record.md`; 020
put the cut into the ledger
(`architecture.kb/the-cut-into-deliverables.md`, five parts: box, record,
carry, roles, driver). Round 1 is `process-trust.kb/round-1.md`.

## In flight

- [ ] Unit 022, live attackers on seeded copies
      (`process-trust.kb/2026-12-15-022-live-attackers-on-seeded-copies.md`),
      and unit 023, the acceptor on a corpus of findings
      (`...-023-the-acceptor-on-a-corpus.md`). Both were launched this
      afternoon; at 15:19 neither brief has a report (the "Report" sections
      are still the empty template). Read them for reports before
      relaunching anything. Seeds 3 are pre-registered in
      `process-trust.kb/seeds-3.md`.

## Next

- [ ] Split `packages/ratchet` into box, record, carry, drive, as a pure
      move (no behaviour change); waits on unit 022.
- [ ] A mutation pass per package before it is marked delivered
      (Skill(mutation-testing)).
- [ ] The trust argument, one per deliverable, in order; a part is
      "delivered" when an agent that did not build it attacked it and failed
      and the owner has tried it; the whole-tree run is last and a smoke
      test only (`architecture.kb/what-the-trust-argument-does-not-show.md`,
      open).
- [ ] Tighten the wording of claims T3 and T4 in
      `process-trust.claims.md` (two T4 breaks, unit 015's report).
- [ ] Fix stale text in `.claude/must-read.kb/when/driving-the-questions-tree.md`
      and `questions/tripwires.yaml`.
- [ ] Cases for each failure `process-trials.kb/what-the-failures-share.md`
      predicts; a table of requirements with no case (`process-cases.md`).
- [ ] Bound what the sittings spend (`architecture.kb/spend-counts-every-party.md`);
      the design sitting stays on Fable by the owner's ruling and counts
      `assistant-to-the-fable` as a party.
- [ ] Task roles and the `Agent` tool: working stipulation is none for
      sub-agents (`architecture.kb/task-roles-and-the-agent-tool.md`).
- [ ] The real question `q=read-footprint-tells-sides-apart` stays paused
      until the owner accepts the trust argument.

## Waits on the owner

- [ ] Try `deliverables/box.md` and `deliverables/record.md` (five and ten
      minutes; no model needed).
- [ ] Rule on the login file being readable in the box with the network
      open; held open in
      `architecture.kb/skipping-the-permission-check-in-the-box.md`.

## Working facts

- Clones for units live under repo-root `trash/copies/` (`unit-010`,
  `unit-016`, `delete-007`; the last stays, owner: not worth bothering).
  Never read repo-root `trash/process-trust/` or sibling `measure/`.
- A stopped background agent cannot be resumed; relaunch from the brief.
- The owner wants `~/bin/alert 'one line'` run when there is something to
  show.
- Peer session `assistant-to-the-fable` (2ece389f, Sonnet) does the design
  sitting's secondary tasks. Manager sessions 459e2660 and 62e47983 are gone.
- Untracked leftovers `result.json` and `trials-2-haiku/` paths in
  `measure2/` are round 2's; not to be continued, not mine to commit.
- Side line with its own entry: `scope-inherited-claude-md-to-its-audience.md`.
- Push `bukzor-tea` from the design sitting.
