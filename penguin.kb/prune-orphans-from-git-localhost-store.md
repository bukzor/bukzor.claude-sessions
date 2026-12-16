---
cwd: /home/bukzor
session:
  uuid: # chronological; append your uuid when picking this entry up
    - a579a336-36b2-42df-9914-bcdf96c48cde
  started: 2026-12-16T13:25:59-06:00
  ended: null # set only when no more sessions are expected (~= about to delete this file) -- not "my conversation ended"
---
# Prune Orphans From git-localhost-store

Remove the store entries under `~/.local/state/git-localhost-store/repos/`
that no repository uses any more, **very carefully** (the owner's words,
2026-12-16), and stop them piling up again. Handed over by session
25182370 (`sitting-psp-design`, in bukzor-tea's `measure2/`), which did
a read-only survey and removed nothing. Everything below is that
session's reading: check it before relying on it.

## Why

On 2026-12-15 the btrfs metadata on `/` filled (ENOSPC on rename). The
owner freed space; the cause was file count, under bukzor-tea's
`trash/` and in this store.

## What the store is (verified 2026-12-16)

- A repository's `.git` is a symlink to
  `~/.local/state/git-localhost-store/repos/NAME`. The entry is the
  repository's only git data, not a copy. Deleting a live entry destroys
  that repository's history. bukzor-tea itself lives there.
- NAME is `claude_code_slug.path_slug(git rev-parse --show-toplevel)`:
  the path normalized lexically (symlinks not resolved), each
  non-alphanumeric turned to `-`. It cannot be reversed (`~/tmp/x` and
  `~/tmp-x` collide), the entry records no worktree path, and a renamed
  worktree keeps pointing at its old NAME (the package's own todo).
- Entries come from the hooks in `init.templatedir`
  (`~/.local/share/git-localhost-store/template-repo`). `git init`
  alone fires none; the first add, commit or checkout relocates `.git`,
  and so does the checkout at the end of `git clone`. Test scratch
  included.
- Source (read 2026-12-16, session a579a336):
  `~/repo/github.com/bukzor/bukzor-tools/packages/git-localhost-store`,
  installed editable. Two commands only, `git-localhost-store [HOOK]`
  and `git-localhost-store-install`: **no prune, no listing, no
  reverse index.** If the store already exists, `relocate.sh` adopts it
  (fetch the fresh refs in, then swap the symlink), which is how
  a re-init at a reused path brings old commits back.
- Two ways a store is used other than a `.git` symlink, neither of
  which the survey checked (counted 2026-12-16):
  - **alternates**: 30,044 stores borrow objects from one of 60 others
    through `objects/info/alternates`. 16 of those 60 lenders are in
    `candidates.json`, and **52 live stores borrow from them**, so
    deleting the candidate list as it stands would break 52 live
    repositories. Lenders are bukzor-tea's `trash/copies-unit-*` and
    the bukzor-tea store itself (9,917 borrowers).
  - **linked worktrees**: 960 stores have `worktrees/`, whose
    worktrees point back with a `.git` *file*, not a symlink.
- bukzor-tmpwatch moves idle `~/tmp` entries into `lost-and-found/`
  with their absolute `.git` symlinks intact, so a store stays in use
  until the purge 30 days later, and is orphaned at that moment. That
  purge is one place growth could be stopped.

## The survey (read-only; files in bukzor-tea's repo-root `trash/store-cleanup/`)

- `git-symlinks.tsv`: every `.git` symlink under `/home/bukzor`,
  `/tmp`, `/dev/shm` (`find -xdev`), path and target. 1,492
  symlinks; 1,481 distinct store entries pointed at, none dangling; 9
  point elsewhere.
- `candidates.json`: `[class, NAME]` pairs, 34,333 of the 35,959
  entries. A candidate passed every test: no symlink points to it; its
  name starts with a scratch prefix; modified over two hours ago; a
  plain directory; and, outside bukzor-tea's trash, no `[remote` in
  its config.

| class (name prefix) | candidates | live | held back |
| --- | --- | --- | --- |
| `-home-bukzor-tmp-boot-` (pytest scratch in ~/tmp) | 32,726 | 71 | 72 have a remote, 6 too recent |
| `-tmp-` | 1,292 | 4 | 12 have a remote, 16 no config |
| bukzor-tea `trash/` | 307 | 1,305 | |
| `-dev-shm-` | 5 | 0 | |
| `-home-bukzor-tmp-` other | 3 | 1 | |
| anything else (the real repositories) | 0 | 100 | 39 orphans, out of scope |

## Open

- [x] Read the tool's source; say what it offers and how names are made.
      (Above, under "What the store is".)
- [ ] Tooling first, in bukzor-tools'
      `packages/git-localhost-store/.claude/todo.md`: the
      `[localhost-store] worktree` key (owner agreed 2026-12-16), and
      `git-localhost-store-scan`, which backfills it and is the scan
      the survey below should be redone with.
- [ ] Redo the survey fresh (it goes stale as tests run); do not trust
      `candidates.json` as it stands.
- [ ] Decide with the owner what proves an entry dead. Known holes in
      the survey: a worktree on another filesystem is not seen
      (`-xdev`); a worktree that was deleted but whose history is
      wanted (a clone with unpushed commits) looks the same as scratch;
      the 39 out-of-scope orphans and the 100 held-back entries need
      the owner's eye, one by one; a store kept alive only by an
      alternates borrower or a linked worktree (above) was counted
      dead.
- [ ] Quarantine before deleting: rename candidates into a sibling of
      `repos/` (atomic, reversible), then check every live repository
      still answers `git status`, then delete. Deletion is the only
      irreversible step; the owner had not yet said whether to go on to
      it without looking.
- [ ] 1,305 live entries are worktrees under bukzor-tea's `trash/`
      (scratch repositories of case runs and seed clones). The
      `sitting-psp-design` session owns those worktrees; ask it (or the
      owner) before treating them as removable.
- [ ] Stop the growth: test suites should not feed the store (an
      isolated git config for tests, e.g. `GIT_CONFIG_GLOBAL=/dev/null`
      or no template), or the store should prune itself. bukzor-tea's
      `measure2` suite alone makes thousands of entries a day.
