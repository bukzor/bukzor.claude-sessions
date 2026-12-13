---
cwd: /home/bukzor/repo/github.com/bukzor/bukzor-agent-skills
focus:
  - /home/bukzor/repo/github.com/bukzor.sandbox/sandbox-repo.kb/github.com/bukzor-sandbox/bukzor-tea.git/CLAUDE.md
  - /home/bukzor/repo/github.com/bukzor.sandbox/sandbox-repo.kb/github.com/bukzor-sandbox/bukzor-tea.git/.claude/must-read.kb
  - docs/dev/claims.kb/design/authorship/price-text-by-load-frequency.md
session:
  started: null
  ended: null
provenance:
  - uuid: 821bd063-7a28-4284-8d47-348dd46d91ce
    started: 2026-12-13T09:37:09-06:00
    ended: null
    summary: >-
      Found the problem while planning headless workers for
      bukzor-tea's measure2/; measured what a launched agent inherits;
      on the owner's ruling, thinned bukzor-tea's root CLAUDE.md to
      what binds every agent beneath it and moved the rest to
      `.claude/must-read.kb/` there, one file per occasion. The owner
      may bring solutions from this entry back to that session.
---
# Scope Inherited CLAUDE.md to Its Audience

Every agent launched in a directory is handed each `CLAUDE.md` on the
path above it, whoever that text was written for. A bounded worker
answering one question was being told the licences of ten standing
sessions, how to alert the owner from a tmux pane, and how to converse
with the owner. Find general-purpose ways to make what an agent
inherits fit the agent, and file what holds in the authorship ledger
(`docs/dev/claims.kb/design/authorship/`).

> [!@bukzor] 2026-12-13, 821bd063: "each parent-directory CLAUDE.md
> should, MUST apply to **all** agents launched in subdirectories / to
> the extent it doesn't, content should be removed or moved to
> subdirectories or must-read occasions"

> [!@bukzor] 2026-12-13, 821bd063, of launching workers from a staging
> directory outside the repo to dodge the inherited files: "this smells
> like workaround, to me. let's also consider what it would take to
> obviate this 'workaround'"

## Measured (2026-12-13, claude-code 2.1.346, host penguin)

Each row is one fresh agent asked, with no tool calls, what it was
given.

| Launch                                                               | CLAUDE.md files                         | Skills list | Told to list must-reads | Starting context |
| -------------------------------------------------------------------- | --------------------------------------- | ----------- | ----------------------- | ---------------- |
| Agent tool, cwd `bukzor-tea.git/measure2`                            | 5: global, `~`, and three on the path   | ~50         | yes                     | ~22k tokens      |
| `claude -p`, cwd an empty directory under `~/tmp`                    | 2: global, `~`                          | ~52         | yes                     | not measured     |
| `claude -p --setting-sources project --disable-slash-commands`, cwd `measure2` | 5                             | none        | yes                     | ~26.6k tokens    |
| `claude -p --bare`, cwd `measure2`                                   | not reached: "Not logged in"            | --          | --                      | --               |

- The five files were 18 KB, about 4.5k tokens: a fifth of the floor.
  The rest is the harness's own prompt and tool definitions. The harm
  is misdirected instruction more than tokens.
- `--setting-sources` does not govern `~/.claude/CLAUDE.md`: it loaded
  with user settings excluded.
- `--bare` skips `CLAUDE.md` discovery by design and takes context only
  from flags, but reads no OAuth sign-in: it needs `ANTHROPIC_API_KEY`
  or an `apiKeyHelper`.
- The Agent tool takes no starting directory, so a sub-agent always
  inherits its parent's path.
- The two token figures come from different launch kinds and are not
  comparable with each other.

## Done in bukzor-tea

The root `CLAUDE.md` went from 10.6 KB to 1.4 KB (the commit "the root
CLAUDE.md holds only what binds every agent beneath it"). Licences and
the path table, the alert rule, certified claims and current work each
became a file under `.claude/must-read.kb/`, bound by a `triggers:`
line in the root file's frontmatter.

Two dry-run probes, each a fresh `claude -p` in `measure2/` asked which
of the root file's triggers its task meets:

| Told it was                                            | Before                                                                      | After                                             |
| ------------------------------------------------------ | --------------------------------------------------------------------------- | ------------------------------------------------- |
| a worker writing three named files and committing them | "discourages the write": no row in the table, so ask the coordinator first | no trigger met, no file read, the write allowed   |
| the session `python-rationalize`, picking up           | no triggers to meet                                                         | reads the licences and the work-in-flight files   |

The "before" column came by accident and is a finding of its own: a
sub-agent started with the Agent tool is handed its parent session's
start-up copy of each `CLAUDE.md`, not the file on disk. An edit to a
`CLAUDE.md` reaches no sub-agent of a session that began before it.

## Open

- [ ] Does a `triggers:` line in a `CLAUDE.md` fire when its occasion
      arrives mid-task, not only when asked at the start? The dry-run
      probes ask an agent to classify; they do not show it noticing.
      `trigger-installation.md` here has the fire-rate method.
- [ ] `~/.claude/CLAUDE.md` reaches every agent on the host, headless
      workers included, and much of it is about conversing with the
      owner (Response Protocol, Shorthand). Split it by audience, or
      show the cost is small enough to leave. `--bare` is the only
      launch found that drops it.
- [ ] A collection directory whose children are unrelated to it:
      `sandbox-repo.kb/CLAUDE.md` tells every agent in every sandbox
      how to create a sandbox. It has no subdirectory to move to, since
      the children are the other audience. Is a must-read occasion the
      answer, or should a collection's rules live beside it
      (`X.jsonschema.yaml` style) and out of the inherited path?
- [ ] `bukzor-tea.git/measure2/CLAUDE.md` points every agent beneath it
      at the design ledger's re-entry path; a worker in a record tree
      there would not need it. Left as found.
- [ ] Harness mechanisms not yet tried: a `claudeMdExcludes` setting
      (unverified that it exists in 2.1.346), `.claude/rules/` with
      `paths:`, fields of an agent definition, the Agent SDK's setting
      sources, `CLAUDE_CONFIG_DIR`, and `--bare` with an
      `apiKeyHelper`. For each: what it drops, what it costs.
- [ ] What is the ~22k-token floor made of, and which part is ours to
      shrink? `lazy-load-system-for-capabilities-disabled-in-context-slimming-pass.md`
      here already patches tool descriptions in transit.
- [ ] A lint for the ruling. Candidate: for each `CLAUDE.md`, a probe
      agent launched in each child directory names the sentences that
      do not bind it. Is there a cheaper static test?
- [ ] File the ruling, and whatever generalizes, as claims in the
      authorship ledger; `price-text-by-load-frequency.md` prices hot
      text by load frequency and says nothing yet of audience.
- [ ] If the harness cannot scope by audience and should, is that an
      upstream request (Skill(upstream-reporting))?

Related entries: `trigger-installation.md`,
`review-global-claude-md-restructure.md`,
`sub-agent-dispatch--isolation--orchestrator-cost--and-abandoned-jobs.md`.
