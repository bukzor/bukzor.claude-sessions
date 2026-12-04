---
cwd: /home/bukzor/repo/github.com/bukzor.sandbox/sandbox-repo.kb/github.com/bukzor-sandbox/bukzor-tea.git/docs/dev/mealy-kernel
session:
  uuid: # chronological; append your uuid when picking this entry up
    - 4de1e1c6-c018-424e-a67a-8d5dcd39869b # started in the old path, docs/dev/mealy-machine-discussion
    - 04ffe457-fee6-4fe8-a4d0-47bf952af393 # a fork of the first at 2026-12-02; holds the 2026-12-04 rulings and made the rename
  started: 2026-12-02T12:18:40-06:00
  ended: null
---
# Mealy Kernel

The one writer of `docs/dev/mealy-kernel/` in `bukzor-tea`: a Lean 4 Lake
package holding the Mealy-machine kernel (`Mealy`) and the TEA library proved
on it (`Tea`). It takes its work from the coordinator, session
`generalized-mvc-boss`, and runs its own sub-agents by handoff files.

## To resume

Read `CLAUDE.md` and `claims.md` in the cwd, then the repo root's
`CLAUDE.md` ("Who writes where") and
`docs/dev/subagent-handoffs.kb/CLAUDE.md` (the postbox). Re-arm the watch on
`.claude/postbox/from/generalized-mvc-boss/` under the cwd. Answer in
`.claude/postbox/from/mealy-kernel/` at the repo root.

## Status

Idle, 2026-12-04. Every plan in the cwd is closed and every unit the coordinator
gave is done; `lake build` and `lake test` pass. It starts no work of its
own choosing.

- [ ] The owner exits `4de1e1c6`. The two agreed on 2026-12-04 that `04ffe457` is the one `mealy-kernel`: sole writer, postbox watcher and sender. `4de1e1c6` writes nothing more.
- [ ] Remove the symlink `docs/dev/mealy-machine-discussion` once no session uses the old path: after `4de1e1c6` exits, and after `04ffe457` restarts from the new path
- [ ] Remove `tea.kb/` once the owner has reviewed it
- [ ] Kernel backlog, waiting for a brief: `CLAUDE.md` in the cwd, "Next steps"
