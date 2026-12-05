---
cwd: /home/bukzor/repo/github.com/bukzor.sandbox/sandbox-repo.kb/github.com/bukzor-sandbox/bukzor-tea.git
focus:
  - docs/dev/subagent-handoffs.kb/owner-modus-operandi.md
  - python/tea/machine.py
  - python/tea/loop.py
  - python/tea/wire.py
  - python/tea/sources/sources.py
  - python/ask.py
  - spec/README.md
  - docs/dev/claims.kb/generalized-mvc.md
session:
  uuid: []
  started: null
  ended: null
provenance:
  - uuid: 738d2a21-1b82-4e99-bcd3-b9a736074b29
    started: 2026-12-04
    ended: null
    summary: |
      python-walk, handoff 012 (the owner walks the Python). It unified what a
      program asks of its host as `sources.Command[Outcome]`, split `tea.py`
      into `machine.py` and `loop.py`, and reached this problem through the
      owner's questions about `Request.response_as`. Its rulings are in the
      handoff's Decisions; its probes are in `trash/route-type-probe/` and
      `trash/request-outcome-probe/`.
---
# TEA Reply Routing: Solution Space

Give the owner a full understanding of one problem in `bukzor-tea`, and of the
whole space of answers to it, so they can rule: how the outcome of a request
gets back into the program that sent it. Today that is `Request.response_as`, a
message kind, and the owner finds it irrational: "how does reply_to:
Kind[Message] make sense? I can't see that it does. I insist our code and its
typing be rational." Then, after two explanations: "I'm still not getting it."
The session is interactive, with the owner at the terminal. What it produces is
understanding and a ruling, not code: probes go in the repo's `trash/`, and
`python/` stays with the agent whose open handoff lists it.

## The problem, as far as python-walk took it

- `step` is pure and cannot wait, so an outcome arrives as a later edge-input
  and has to become one of the program's messages (ledger: `REQ_RESP`,
  `DATA_PORTS`). Something must say whether a reply is wanted, and which
  message it becomes. Today `response_as` does both.
- A reply has to reach its sender at any depth of nesting, as data (`ROUTE`).
  No machine nests requests yet.
- The owner's ruling of 2026-12-04, a `[!TODO]` in `spec/README.md`: a route is
  the name of a kind of message, its string exists only on the wire, and once
  nesting is built a path is a sequence of names added by the wiring. Commit
  `7bbcc1b` replaced the string routes (`Msg("/answer", m)`) with kinds
  (`Answer(doubled)`).

## Positions on the table

Agent-standing and unruled, from python-walk. A starting inventory, not the
space: build the space afresh.

- Today: `Kind = Callable[..., M]`. The type admits a lambda. It exists because
  pyright won't let `decode` call a `type[T]` with an argument.
- `type[Message]`, with `decode` narrowing by a checked `TypeGuard`. Rational,
  and verified under pyright strict and basedpyright "all". The outcome is
  checked at run time only.
- `Command.reply_as` using `Self`, with a covariant `Request`. The outcome is
  checked statically, but the route is typed as a callable, backed by an
  `assert` (`trash/request-outcome-probe/e_final.py`).
- The owner's strawman, `type Route = Sequence[str]`. No static check, and
  `step` needs a registry of message kinds by name.
- Eliminate `response_as`: the reply echoes the command, `Reply(command,
  outcome)`, so it also says which ask it answers; a `Command[None]` gets no
  reply; a route exists only where wiring adds one. python-walk recommended
  this at about 75%. Its typing is untested.

Incidental: `Request` is invariant today, because it's a frozen PEP 695
dataclass. `ask.py` passes only because each request is built where its type is
expected.

## Working with the owner here

Start from plain-English descriptions of what each thing is and does, and let
names and designs follow from them. A list the owner offers is input to your
own pass, not something to grade: python-walk graded three such lists and was
corrected each time.

- [ ] Build the owner's understanding of the problem from first principles, then
      walk the solution space with them.
- [ ] Before recommending the echo design, test its typing: a `Reply` matched
      against a program's union of commands, under pyright strict.
- [ ] The owner rules. Hand the code change to whoever holds `python/`, and the
      ledger and spec changes to the coordinator (`generalized-mvc-boss.md`).
