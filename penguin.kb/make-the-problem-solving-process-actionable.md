---
cwd: /home/bukzor/repo/github.com/bukzor.sandbox/sandbox-repo.kb/github.com/bukzor-sandbox/bukzor-tea.git/measure2
session:
  uuid: # chronological; append your uuid when picking this entry up
    - 821bd063-7a28-4284-8d47-348dd46d91ce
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

## Status (2026-12-13, end of 821bd063)

The first system is built and closed (`first-system.md`): the `ratchet`
and `tripwires` packages, three task agents, the driver's procedure, the
tripwire register. One question is answered by three recorded runs. The
owner continues in a restarted `sitting-psp-design`.

- [ ] Run the second question, `questions/q=read-footprint-tells-sides-apart`
  (the manager's). Its propose run was held at 11:17 because the allowance
  gate read 197% weekly; the driver's procedure rechecks before any launch.
  When it has a verdict, `git rm live-question.brief.md`, the ticket that
  asked for it.
- [ ] Rule or close the five open claims the first pass left in
  `problem-solving-process.kb/design.kb/architecture.kb/`
  (`grep -rl '^standing: open'`): start with `the-driver-is-a-program.md`,
  and let the second pass decide the rest.
- [ ] Check that `model: fable` in the two sitting definitions takes
  effect (the banner of a fresh session shows the model).

Accepted on the coordinator's warrant, not reviewed by the owner: the three
build units of the first system. Agent drafts awaiting any ruling are marked
where they stand: the 500,000-token limit (`questions/spend-limit.yaml`),
both `need.yaml` records (`by: surrogate`), every agent definition and
the driver's procedure (`[!DRAFT]`).

A side line this session opened has its own entry:
`scope-inherited-claude-md-to-its-audience.md`.
