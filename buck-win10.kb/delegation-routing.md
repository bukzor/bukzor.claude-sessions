---
cwd: /home/bukzor
session:
  uuid: # chronological; append your uuid when picking this entry up
    - 5694b6d7-bc02-4d92-84a6-d2342b4c661c
  started: 2026-12-21T12:10:51-06:00
  ended: null # set only when no more sessions are expected (~= about to delete this file) -- not "my conversation ended"
---
# Delegation Routing

Where delegated work runs: in-process `Agent`, headless `claude -p`, or a
headful tmux session. The 2026-12-21 rule is in force at
`~/.claude/must-read.kb/when/spawning-a-sub-agent--delegating-a-task.md`
("Where it runs"): writers go headful, read-only work goes in-process or
headless, quick messages to exited sessions use `~/bin/claude-msg`, and agent
teams stay off. Commits: 113e11a, bacfb76, 029d15c.

Findings (tested on v2.1.353; detail in
`~/trash/open-questions-ruled/delegation-separate-sessions-vs-in-process-agents.md`):

- A `-p` session resumes headful with its full history, and an exited
  headful session takes a `-p --resume` message.
- A `-p` message into a *running* session forks a sibling branch in its
  `.jsonl`. The running session never sees it, and its history drops it
  after exit. `claude-msg` refuses this case.
- The `Agent` tool's `name` parameter exists only with
  `CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS=1`, and then a named spawn becomes a
  teammate (anthropics/claude-code#71723, #88849, #105258).

## Follow-ups

- [ ] About 2026-12-28, or once about five headful session trees exist:
  design the tmux self-organizer,
  `~/.claude/ideas.kb/2026-12-21-000-Agent-tree-roots-self-organize-into-named--numbered-tmux-sessions.md`.
  While doing so, check whether the routing rule's draft report-file
  sentence held up in practice.
