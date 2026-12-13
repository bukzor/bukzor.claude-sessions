---
cwd: /home/bukzor/.claude
focus:
  - CLAUDE.md
session:
  started: null
  ended: null
provenance:
  - uuid: 821bd063-7a28-4284-8d47-348dd46d91ce
    started: 2026-12-13T09:37:09-06:00
    ended: null
    summary: >-
      Thinning bukzor-tea's root CLAUDE.md, the agent added one
      sentence of its own and marked it `[!DRAFT]` as the global rule
      requires. The owner asked what the mark was for, then ruled the
      litter harmful and split the question off to this entry.
---
# Draft Markers: When Agent Authorship Is Worth Marking

`~/.claude/CLAUDE.md` ("Confidence licenses acts, never laws") has
every agent mark normative or standing text it authors `[!DRAFT]`,
dated and vetoable, where the text enters. Agents obey, and the marks
are now everywhere, most of them telling the owner nothing. Decide what
the mark is for, where it earns its place, and what carries its
function more cheaply everywhere else. Then amend the rule and sweep.

> [!@bukzor] 2026-12-13, 821bd063, of a `[!DRAFT]` on one sentence in a
> repository-root CLAUDE.md: "what's the purpose of marking draft?"

> [!@bukzor] 2026-12-13, 821bd063: "useless !DRAFT markers littered
> everywhere has negative utility"

## Found (2026-12-13)

| Repository                    | `[!DRAFT]`        | `[!@bukzor]`      |
| ----------------------------- | ----------------- | ----------------- |
| `bukzor-tea` (11 days old)    | 280, in 210 files | 211, in 108 files |
| `~/.claude`                   | 25, in 17 files   | not counted       |
| `bukzor-agent-skills`         | 94, in 82 files   | not counted       |

- 30 of `bukzor-tea`'s are in `CLAUDE.md` files and its must-read
  bank: the text loaded most often carries the mark at full price.
- Nothing in `~/bin` or `~/.local/bin` reads the mark. Its only reader
  is whoever reads the sentence.
- The instance that raised this: the mark sat after two sentences, a
  fact and a directive, and read as doubt about the fact ("is the tree
  potentially not shared?"). A mark of authorship was taken for a mark
  of confidence.
- A mark has no way to end. Nothing says when a draft stops being one:
  no expiry, and no step where the owner's silence or use ratifies it.

## Open

- [ ] What did the rule buy? Its stated job is that an agent's
      sentence is never taken for the owner's ruling. Find cases where
      a mark was vetoed or consulted, and cases where an unmarked
      agent sentence was mistaken for a ruling. The transcripts under
      `~/.claude/projects/` have both, if either exists
      (Skill(claude-code-archeology)).
- [ ] Invert the marking? Agent authorship is the common case, so mark
      the rare one: text is the agent's unless it carries
      `[!@bukzor]`. The claim ledgers already work this way
      (`standing: user` against `standing: agent` in frontmatter).
      What would be lost: the "vetoable" invitation, and the date.
- [ ] Does git already carry it? Blame and the commit message give
      author, date and reason for any line. What they do not give is
      visibility at the point of reading.
- [ ] Do agents weigh a `[!DRAFT]` sentence less than an unmarked one?
      If so the mark weakens instructions the owner would have kept,
      and its effect on behaviour is the larger cost. Probe: the same
      instruction marked and unmarked, a task that tests compliance.
- [ ] Where might a mark still earn its place? Candidates: text in the
      owner's own files (`~/.claude/CLAUDE.md`), a reading of a ruling
      that could be the wrong reading, a rule that binds other agents.
      Test each against the first item's evidence.
- [ ] If kept anywhere, give it an end: a date after which it lapses
      into plain text, or a ratifying act.
- [ ] Amend `~/.claude/CLAUDE.md` with what is decided, as the owner's
      ruling.
- [ ] Sweep the existing marks under the amended rule: `bukzor-tea`,
      `bukzor-agent-skills`, `~/.claude`. Mechanical once ruled.

Related entry: `scope-inherited-claude-md-to-its-audience.md`, the
session this came from; `review-global-claude-md-restructure.md`.
