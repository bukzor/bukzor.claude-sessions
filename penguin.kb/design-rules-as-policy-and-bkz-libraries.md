---
cwd: /home/bukzor/repo/github.com/bukzor.sandbox/sandbox-repo.kb/github.com/bukzor-sandbox/bukzor-tea.git/measure2
session:
  uuid:
    - c2c75d77-f23e-4a94-9e76-0e88e0924ed2
  started: 2026-12-15T10:41:00-06:00
  ended: null
---
# Design rules as policy, and the bkz libraries

From measure2's claude invocations to a general policy for commands and
libraries: what the owner's systems should expose, and how, written down
so future design work derives from it.

Done 2026-12-15:

- `~/.claude/design-rules.kb/` is a policy ledger (label, standing, force;
  policy schema per collection). `bash.kb` renamed `cli.kb`. 35 new rules
  (cli.kb, root, python.kb), `why:` into the design claims below; bodies
  never cite them.
- `~/.claude/docs/dev/claims.kb/design/`: the goals and facts the rules
  rest on. `technical-policy.kb/`: two policies for writing governing prose
  (derive before stipulating; design claims stay out of end-user text).
- Trigger `must-read.kb/before/designing-a-command-a-library-or-an-API.md`;
  `reference.kb/python/style.md` example main; Values line (owner reworded).
- bukzor-agent-skills `cdfa4ae`: llm-claims signing writes the premises a
  claim should rest on. bukzor-tools: todo
  `2026-12-15-000-bkz-libraries--make-the-design-rules-the-shortest-path`
  with the prior-art report beside it.

Open:

- [ ] A ruling sitting on design-rules.kb's agent-standing rules
      (`grep -rl 'standing: agent' ~/.claude/design-rules.kb`): 21 older,
      unmarked ones, plus this session's `[!DRAFT]` ones.
- [ ] OWNER_PARITY_STRENGTH (`docs/dev/claims.kb/design/`) is open: is what
      the owner repeats the same act, or an equivalent one?
- [ ] design-rules' `cli.kb`, `python.kb`, `redo.kb`, `rust.kb` are the
      older `.kb`-inside-a-ledger form; fold into the llm-claims-kb
      theories-are-plain-directories migration when it runs.
- [ ] `llm-claims-kb-graph design-rules.kb` aborts in `edgepaint` (core
      dump); `llm-claims-kb-dot` works.
- [ ] bukzor-tools `.claude/todo.md` doesn't list the new todo.kb file
      (todo.md held another session's uncommitted hunk).
- [ ] measure2 `tripwires --help` treats `--help` as a path.
- [ ] bukzor-tea `trash/cli-policy-prior-art/` is now copied to
      bukzor-tools; discardable.
