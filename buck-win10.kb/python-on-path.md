---
cwd: /home/bukzor
session:
  uuid: # chronological; append your uuid when picking this entry up
    - d1bf5615-0a20-407f-af8e-c597c9162d93
  started: 2026-11-29T10:59:45-06:00
  ended: 2026-11-29T13:34:51-06:00
---
# Which Python answers `python`

The design that came out of this session is in dotfiles, at
`~/docs/dev/design.kb/python.md` and `python.kb/`. That ledger is the
authority. This entry is the narrative of how the design was reached.

The user noticed a lot of Pythons on `$PATH` and suspected cruft. Having
several interpreters turned out to be fine. The real problem is that nobody
chose who answers the bare names `python` and `python3`, and separately the
home venv is broken. The scripts, and the logs they write, are in
`python-on-path.kb/`.

## Findings (signed: this session, 2026-11-29)

- Today `python` runs `~/bin/python`, a 2023 wrapper that calls `python3`.
  `python3` then finds Homebrew's 3.15.2, which is only there because
  ffmpeg, glib, pulseaudio, sdl2-compat, sdl3 and whisper.cpp depend on it.
  It isn't in `brew leaves`, so the user never asked for it.
- `~/bin/shim/python` is the same wrapper again, word for word. `~/bin/python`
  comes first on PATH and hides it.
- `~/.venv` (3.13, the home uv workspace, added to PATH by `~/.envrc`) has
  been empty since it was rebuilt on 2026-11-27. `uv sync` in `~` fails because
  `~/pyproject.toml` names two workspace members, `prototype.chatfs` and
  `bukzor.rust-practice`, that were never cloned on buck-win10. As a result,
  pynvim is missing and nvim's python3 provider is broken: `.vimrc.d/0005-nvim-providers.vim`
  points at `~/.venv/bin/python3`.
- **Not cruft:** the uv-managed 3.12 and 3.14. Seven venvs and tools are built
  on 3.12 (every deadlock venv, and git-filter-repo), and six on 3.14 (the
  skills, sessions.kb, the bukzor-tools tool, and the llm-kb venvs). An earlier
  answer in this session called both of them cruft. That was wrong, and the
  survey (`000-survey.before.log`) is the evidence.
- **Not cruft:** `/usr/bin/python3` (3.12.13) belongs to the distro.
- Homebrew's python@3.15 *package* has to stay. Its dependents above need it,
  and so does mason's basedpyright venv, which reaches it through
  `/home/linuxbrew/.linuxbrew/opt/python@3.15`. Its *links on PATH* can go:
  `brew unlink` takes away the links but not the `opt/` path that the
  dependents use. Nothing needs sudo, because the Homebrew prefix is owned by
  bukzor.
- Both uv's 3.13 and Homebrew's 3.15 come with pip and are marked
  EXTERNALLY-MANAGED. The `~/bin/shim/pip` behaves the same whichever one
  `python` finds.
- `uv python install --default` works in uv 0.10.2. It prints a warning that
  the option is experimental unless `--preview-features python-install-default`
  is passed. A trial run with `UV_PYTHON_BIN_DIR` set to a scratch directory
  created `python`, `python3` and `python3.13` links.

- uv here is the distro's `/usr/bin/uv`, version 0.10.2, which Alpine 3.23
  pins. It knows only `3.15.0a5`. Homebrew has uv 0.13.10. The distro uv
  has to stay, because the `deadlock-builds` runit service runs `uv` with
  `PATH=/usr/bin:/bin`.
- `bukzor.rust-practice` is empty on GitHub (checked 2026-11-29). The
  `claude-jsonl-display/python` member came in with 707335f (2026-04-08) and
  only ever existed on penguin. It is a member, not a dependency, so a plain
  `uv sync` never installed it on any host.

## Rulings

- [!@bukzor] 2026-11-29: the default `python` should be the latest stable,
  3.15, not 3.13.
- [!@bukzor] 2026-11-29: pushing `claude-jsonl-display/python` from penguin
  isn't possible right now, and the venv repair shouldn't wait for it.

## Plan [!DRAFT]

uv owns the unversioned names and points them at 3.15. Homebrew's Python
stops appearing on PATH. The distro's Python stays.

- [x] `000-survey.sh before` (2026-11-29 11:42). Two things went wrong with
  this log. It was run from inside `sessions.kb/`, whose `.envrc` puts its
  own 3.14 venv first on PATH. And the survey aborted at `pip`, which exists
  but fails to run, so the venv section is missing. The script was fixed in
  place afterward. The venv list from 11:21 is in the Findings above. Run
  every step from `~` and invoke it by its full path. A script's `cd ~`
  can't undo direnv.
- [x] `002-uv-owns-python.sh` (11:42). Every change it makes landed. Its
  closing checks were thrown off by the `sessions.kb/` venv and died on
  `pip`. A recheck from `~` showed `python`, `python3` and `pip` all coming
  from uv's 3.15.2 in `~/.local/bin`.
- [x] `001-sync-home-venv.sh`: this installed 16 packages. The imports work
  and nvim's provider prints "provider ok". The diff touched
  `pyproject.toml` (one line) and `uv.lock` (eight).
- [x] `003-brew-unlink-python.sh`: the unlink went through and ffmpeg still
  runs. `basedpyright --version` failed with `Error relocating ...nodejs_wheel/bin/node:
  fcntl64: symbol not found`. **The unlink didn't cause this.** Mason
  rebuilt that venv at 11:00, before any step here, using Homebrew's glibc
  `python3`, which was first on PATH then. So pip picked the manylinux node
  wheel, and Alpine's gcompat loader (`/lib/ld-linux-x86-64.so.2`) can't run
  it. The kernel follows node's ELF interpreter, so no PATH link was
  involved. A scratch venv on uv's musl 3.15 got the musllinux wheel instead,
  and `basedpyright 1.40.2` ran. The log on disk is from a rerun at 11:57,
  after step 004, and passes cleanly ("0 symlinks removed"). The first run's
  log was overwritten by that rerun and survives only as this note.
- [x] `004-rebuild-mason-basedpyright.sh`: mason fetched the musllinux node
  wheel. The venv's `home` is now `~/.local/bin`, and `basedpyright 1.40.2`
  runs. The `home` link follows uv's default: if the default moves to a new
  minor version (`--default 3.16`), this venv's `lib/python3.15` stops
  matching its interpreter, and mason has to reinstall it.
- [x] `005-scan-gcompat.py`: scans every x86-64 glibc ELF under `~`,
  `/usr/local` and `/opt` for symbols gcompat can't resolve. 1599 ELF files
  were found, 73 of them x86-64 glibc builds, and 32 of those are BROKEN. See
  `005-scan-gcompat.log` and the next section.

## Same breakage elsewhere (signed: this session, from `005-scan-gcompat.log`)

The pattern: a glibc-built binary landed on this musl host, usually because a
glibc tool chose the package variant.

- **Live, on PATH:** `~/.volta/bin/volta*` fails on `__res_init`. Running it
  confirmed this. Its binaries date from 2024-12-05, it has no node shims,
  and `node` resolves to `/usr/bin/node`. It looks like a dead install that
  only takes up PATH entry 7.
- **Off PATH, dormant:** under `~/.local/share/pnpm/`, the `.tools/pnpm/12.8.1`
  `@pnpm/exe` binary and the `global/` claude-code-linux-x64 2.1.316 with its
  `claude` shim. The working `pnpm` (12.8.1) is the launcher script at
  `~/prefix/pnpm/bin/pnpm`, and the working `claude` is `~/.local/bin/claude`,
  a musl build.
- **Project `node_modules` holding `-gnu` variants**, which break when the
  project runs here: nx and sharp/libvips in `repo/claudecodeui` and in the
  three `repo/mine/bukzor/bukzor-subtree-experiment/*`, plus `~/.npm/_npx/973fb08ee51bb939`.
  Reinstalling under a musl node should pick the `-musl` variants. That is
  unverified.
- **Trash and caches:** copies in `~/trash/merge-008`, `claude/deadlock/trash/`,
  and the pnpm store. In the store, the `load:` errors appear because files are
  stored by content hash with no sibling libraries next to them, so they
  duplicate the sharp entries above.
- **Not broken:** Source2Viewer-CLI and its libs (deadlock data tools),
  rolldown, and Homebrew's test fixtures. No venv contained a glibc lib.
- [x] `000-survey.sh after` (12:08), the record of the end state. `python`,
  `python3`, `python3.15`, `pip` and `pip3` all resolve to uv's musl 3.15.2,
  and no venv is built on Homebrew's Python.
- [x] Committed to dotfiles as e2097d5: the wrapper deletions, plus
  `pyproject.toml` and `uv.lock`. Every other host that gets this change
  needs its own
  `uv python install --default 3.15`, using a uv recent enough to know
  3.15, or `python` there falls through to whatever else is on its PATH.

## Node: volta can't work here (signed: this session, 2026-11-29)

- What's intended: `docs/dev/adr/2026-02-13-000-global-npm-tooling-management.md`
  gives volta one job, managing the node version, and `pnpm add -g` installs
  everything global. `setup/volta.sh` runs `brew install volta` and then
  `volta install node`. The same ADR also says: "Any other corepack source
  (brew, nvm, system node) is equally acceptable."
- On buck-win10, `~/.volta/bin` holds upstream's v2.0.2 linux tarball
  (2024-12-05). Upstream publishes only a glibc Linux build. `~/.volta` has
  no `tools/`, which means `volta install node` never succeeded here.
- Even if volta itself ran (Homebrew's build would), the nodes it installs
  are nodejs.org's official Linux builds, which are glibc-only. They would
  fail here the same way basedpyright's node did.
- Upstream's README now says "Volta is unmaintained", recommends mise, and
  links issue #2080. Its last release is v2.0.2 (2024-12-05).
- What actually provides node here: Alpine's `nodejs` 24.14.1 (listed in
  `/etc/apk/world`), with pnpm 12.8.1 and corepack self-hosted in
  `~/prefix/pnpm/bin`. The ADR's "system node" clause covers this.
- I suggested taking node from each host's own package manager instead. The
  user rejected that, because those packages lag far behind:
  > [!@bukzor] 2026-11-29: "these tend to be terribly behind. i don't think
  > this is feasible, generally. we need somthing 'on the order of' volta
  > that lets us fetch bleeding edge and/or outdated node runtimes."
- [x] Revisiting the ADR was tracked in dotfiles as
  `~/.claude/todo.kb/2026-11-29-000-port-node-from-volta-to-mise.md`.
  Resolved 2026-11-29: mise owns node here (node 26.13.1 musl, shims on
  PATH), apk's `nodejs`/`npm` are removed, and `~/.volta` is moved to
  `~/trash/volta-2026-11-29`.

## Open

- [x] Other hosts no longer need a manual `uv python install --default`.
  `~/bin/python`, with `python3` as a symlink to it, replaced the deleted
  wrappers on 2026-11-29 and does it lazily, in the same spirit as
  `~/bin/brew`. If uv's default link in `~/.local/bin` is missing or
  dangling, it runs `uv python install --default` (after `brew install uv`,
  if there is no uv) and then hands off. uv picks the version from the usual
  pins, and with no pin it picks the latest. The first version ran uv from
  `/`. That worked around the stale `~/.python-version` (3.13) instead of
  fixing it, and the user ruled it the wrong solution (2026-11-29).
  - The user un-pinned `~` with `git rm .python-version` (2026-11-29). uv
    rejects `latest` as a pin value ("Ignoring unsupported Python request"),
    so un-pinning is the only way to get latest. Changing the pin to 3.15
    had rebuilt `~/.venv` empty, 0.1 s after the edit. A `uv sync` repaired
    it on 3.15.2.
  - Superseded the same day, with the user's agreement. A `--default` link
    reads the directory's pin once, at install time, and is global after
    that: a first run inside a 3.12-pinned project linked `python` to 3.12
    for every directory. Now `~/bin/python` resolves on each call with
    `uv python find --system --managed-python`, so it follows `$PWD`'s pin,
    else the global pin, else the latest; it ignores venvs. If nothing
    resolves, it runs `uv python install`. That costs about 11 ms per call.
    `--managed-python` keeps uv off PATH, so it never runs the wrapper while
    resolving. The test with a 3.11 pin and downloads disabled failed fast
    instead of recursing.
  - `~/.local/bin/python{,3}`, left by `--default`, stay. Mason's basedpyright
    venv runs through `~/.local/bin/python3`.
  - Superseded again the same day. Resolving per `$PWD` meant that 30 of the
    34 Python scripts in `~/bin` (`#!/usr/bin/env python[3]`) ran on
    whatever their caller's directory pinned, for example 3.12 inside
    deadlock.
    > [!@bukzor] 2026-11-29: "we want ~/bin to behave 'as if' they
    > participate in ~/.venv"
  - Now `~/bin/python` runs
    `exec uv run --quiet --project ~ --frozen --managed-python python "$@"`.
    That is `~/.venv`'s interpreter and packages, with `~`'s pins (never the
    current project's), and the working directory kept. uv creates or
    re-syncs the venv from `uv.lock` as needed and never rewrites the lock;
    the test fully uninstalled pyyaml and the next `python` call put it
    back. About 11 ms per call. `--managed-python` keeps uv off PATH, so it
    never finds the wrapper again.
- [x] `pip` is `uv pip` aimed at `~/.venv` (dotfiles 4107fa7; PIP_SHIM in
  the ledger). `~/lib/pythonpath` joined the home workspace (895122c;
  LIB_IN_WORKSPACE).
- [ ] Open in the ledger: PYTHONPATH_SCOPE, which decides whether the
  `PYTHONPATH` export can go. It needs a check of repos under `~/repo` and
  `~/claude` for `bukzor.*` imports, then the owner's ruling.
- [ ] Delete `~/.local/bin/python{,3}` once mason's basedpyright venv is
  rebuilt through `~/bin/python`. This is tracked in dotfiles' todo.md.
- [!DRAFT] Leftovers that only take up space: `~/.local/share/pnpm/.tools/`
  (the glibc `@pnpm/exe`). The pnpm `claude` and its `global/` package are
  already a todo.md item ("buck-win10: trash the pnpm `claude`"). Deleting
  these is the owner's call. (`~/.volta` went to `~/trash/` 2026-11-29.)

## Considered, not planned

- Trimming the workspace in `~/pyproject.toml` so `uv sync` works without the
  clones. That would break chatfs on penguin, because the file is shared
  across hosts through dotfiles.
- Taking `.venv/bin` out of `~/.envrc`. chatfs-cli's entry point is installed
  there, so that line is doing real work.
- Removing the `~/.local/bin/python3.12` link that uv created. It hides the
  distro's 3.12.13 behind 3.12.12, a patch-level difference, and taking it out
  isn't worth the churn.
- `rm -f` on `/opt/homebrew/bin/python3`. It works, but Homebrew keeps no
  record of it and a later link step would quietly put the file back.
  `brew unlink` makes the same change and Homebrew remembers it. Unverified:
  whether `brew upgrade` relinks a keg that was unlinked. The `after` survey
  following the next upgrade will answer that.
