---
cwd: /home/bukzor/repo/github.com/bukzor.sandbox/sandbox-repo.kb/github.com/bukzor-sandbox/bukzor-tea.git
focus:
  - python/.claude/rationalize.md
  - python/.claude/rationalize.kb/CLAUDE.md
  - python/.claude/todo.kb/2026-12-06-000-The-formalization-follows-the-Python.md
  - python/README.md
  - python/tea/tea.py
  - python/ask.py
  - python/canvas.py
  - spec/README.md
session:
  uuid: [fc9655ba-8b69-4d13-93c8-ad89ffa36458, a6eaef15-f339-4554-a887-bffb56587ab9]
  started: 2026-12-05
  ended: null
provenance:
  - uuid: 738d2a21-1b82-4e99-bcd3-b9a736074b29
    started: 2026-12-04
    ended: null
    summary: |
      python-walk, handoff 012 (the owner walks the Python). It reached the
      owner's doubt about `Request.response_as`, which this line of work began
      from. Its rulings are in that handoff's Decisions.
---
# python-rationalize

The session `python-rationalize` (named 2026-12-06; before that this entry was
`tea-reply-routing-solution-space`). It makes `bukzor-tea`'s Python minimal and
rational by the owner's reading test: "lines of python should 'read into
english' as sensical statements". It coordinates sub-agents, one unit at a
time, and writes `python/` and, since 2026-12-06 by the owner's word, `spec/`.
`python-walk` (handoff 012, idle) should pull before editing either.

It began as a question, how a request's outcome gets back to the program that
sent it (`Request.response_as`), and the owner turned it to code on
2026-12-05. That question is closed: there is no request, reply or route. A
program is given events and causes events.

## Where everything is

- The plan, its route, the owner's rulings in their words, and what waits for
  the owner's veto: `python/.claude/rationalize.md`.
- The rules every sub-agent reads, and one handoff file per unit:
  `python/.claude/rationalize.kb/`.
- What the formalization (the Lean, the ledger) must be told, for later:
  `python/.claude/todo.kb/2026-12-06-000-The-formalization-follows-the-Python.md`.

## Status, 2026-12-06 17:30

Units 001 to 021 are done. The design now: an event is an instance of its own
class; a subscription is an object (`tea.Each`, `tea.Sampled`); no level
input; monitors give traces; the pump serves `Sampled` itself and `Sampling`
is the reference it is tested against. The owner's terms: a subscription is a
"mealy machine", a program a "tea machine".

- [ ] 022, running: every subscription is a mealy machine over sources; the
      reference becomes one general rule; the two layers agree without
      exceptions.
- [ ] 023: starting is an event (`init` gives only a state; no
      `tea.UNSTARTED`). The owner agreed.
- [ ] 024: a host module is one kind. Unruled.
- [ ] 025, briefed: `spec/` retconned to the Python, traces regenerated. Waits
      for 022 and 023.
- [ ] A fourth review by the reading test.
- [ ] Hand the formalization todo to the coordinator, `generalized-mvc-boss`,
      who has not been told of any of this.
