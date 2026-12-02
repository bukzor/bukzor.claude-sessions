---
cwd: /home/bukzor/repo/github.com/bukzor.sandbox/sandbox-repo.kb/github.com/bukzor-sandbox/bukzor-tea.git
session:
  uuid: # chronological; append your uuid when picking this entry up
    - 8066d08a-6a2a-4e6c-9f21-2031bdec9bb4 # ran from ~/repo/github.com/bukzor/claude-empty
    - b3052440-3599-456a-82dd-73ae51cd318b
  started: 2026-12-02T14:00:11-06:00
  ended: null
---
# Generalized MVC: Boss

Coordinator of every agent in `bukzor-tea`, by the owner's appointment
(2026-12-02, recorded in the repo's `CLAUDE.md`). The task: carry one example
from the Lean kernel to a TypeScript program the owner believes solves their
`my-own-shadertoy` keyboard problem. The plan is
`/home/bukzor/repo/github.com/bukzor.sandbox/sandbox-repo.kb/github.com/bukzor-sandbox/bukzor-tea.git/docs/dev/subagent-handoffs.kb/kernel-to-tea-bridge.md`.

## To resume

Read, in this order: the repo's `CLAUDE.md` (who writes where),
`docs/dev/subagent-handoffs.kb/owner-modus-operandi.md` (how the owner directs
agents, and so how the boss does), the plan above
(route, waves, success criteria), and the `!` claims at the top of
`docs/dev/claims.kb/generalized-mvc.md` (the owner's goals and rulings). Then
re-arm the postbox watch that `docs/dev/subagent-handoffs.kb/CLAUDE.md` gives,
on `.claude/postbox/from/mealy-machine-discussion/` at the repo root.

## Status

- [ ] The owner left 2026-12-02 15:50, to resume the next day. What waits for
      them is `docs/dev/unruled.kb/` in the repo, one file per question: record
      each answer in its home and delete its file.
- [ ] The owner said on 2026-12-02 that they mean to take the `unruled.kb`
      pattern into their own workflow the next day. Bring to that:
      `Skill(review-open-questions)` says rulings are presented where each item
      lives, "never a review-shaped register minted for the occasion", and
      `unruled.kb` is such a register, kept thin by holding pointers only. The
      two need reconciling in the skill.
- [ ] Wave 2, launched 2026-12-02 15:50 on the coordinator's warrant, ahead of
      the owner's review of the spec. Units 003 (kernel session, Lean rungs 2
      and 4, by postbox), 004 (Python) and 005 (TypeScript), beside the plan.
      Receive each; then brief the kernel's next unit from the plan's list.
- [ ] Wave 3 once the bindings replay every trace.

The kernel session reviewed the spec (unit 002) and its changes are taken up in
the spec, the plan and the ledger.

The kernel session is watching its postbox: an `inotifywait` on
`docs/dev/mealy-machine-discussion/.claude/postbox/from/generalized-mvc-boss/`
was live on 2026-12-02.

## Peers

- `mealy-machine-discussion-0d`: the Lean kernel, live, sole writer of
  `docs/dev/mealy-machine-discussion/`. It runs its own sub-agents. Its account
  of its work is that directory's `claims.md` and `CLAUDE.md`.
- `mvc-generalized`: retired by the owner on 2026-12-02. It wrote the ledger
  before the coordinator took it over.

## What the review found, that the plan answers

Agent-signed (the coordinator and two review sub-agents, 2026-12-02).

- Only the ledger holds the owner's current goal. `SPEC.md` is an npm library
  spec, untouched since 2026-11-27; all 18 of its decisions are open and none is
  ruled.
- Nothing anywhere checks an implementation against a spec. The trace files are
  the first such thing.
- The kernel builds with no `sorry` and its headline theorems say what its docs
  claim. Its `Machine` record emits one output per tick and has no view, so the
  ledger's SHAPE needs an encoding into it.
- The kernel's trace exporter was planned for finite `Term`s only; it must work
  on `Machine` to serve as the oracle.
- The spikes' "message constructor" route is data only to pickle in Python, so
  the trace uses a string path.
- The bridge lands on `Machine`, not on `Term`: a program with unbounded state
  gets the theory and none of the automation (`decEq`, `minimize`).
