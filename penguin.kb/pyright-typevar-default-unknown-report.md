---
cwd: /home/bukzor/repo/github.com/bukzor.sandbox/sandbox-repo.kb/github.com/bukzor-sandbox/bukzor-tea.git/trash/never_output_repro/issue
session:
  uuid: # chronological; append your uuid when picking this entry up
    - 1aafc070-e230-48b0-9463-8271166b9682
  started: 2026-12-06T21:07:40-06:00
  ended: null # set only when no more sessions are expected (~= about to delete this file) -- not "my conversation ended"
---
# Pyright TypeVar Default Unknown Report

Filed <https://github.com/microsoft/pyright/issues/12105> on 2026-12-06: a
TypeVar's default is replaced by `Unknown` when an argument's type has `Never`
in it, as `()` does. The thread is enrolled with `upstream-replies`; this entry
is where its nag leads. No maintainer had replied when the session ended.

The drafts, the posted text, and why each draft was replaced are in the `cwd`
above (`issue.md`, `issue.kb/`). That directory is under a gitignored `trash/`,
so the GitHub issue is the only copy that is backed up.

## State

- The cause is confirmed, not guessed: with the statement at
  `typeEvaluator.ts#L26536-L26539` (tag 1.1.414) removed, `demo.py` and the
  owner's original `Pump` case both pass. That test was a one-statement edit to
  the minified `dist/pyright-internal.js` of `npm pack pyright@1.1.414`, in a
  scratchpad that does not survive a reboot. In the bundle the statement reads
  `n&&n$(e,X.UnknownType.create(),n)` inside the `isNever` branch of
  `assignType`.
- Pyright's test suite and mypy_primer were never run against that change.
- Pyright has an AI contribution policy (`AI_POLICY.md`, 2026-11-19). A report
  goes through the `agent.yml` form with the reporter's own words; a pull
  request has to be the owner's own work, understood and described in the
  owner's words.
- The owner decided to wait for a maintainer's ruling before offering a patch.
- Triage is by Rich Chiodo and Bill Schnurr now. Eric Traut comments rarely.

## Open

- [ ] When a maintainer replies on #12105, read it with the owner.
  - [ ] If it is accepted as a bug, or a fix is invited: run pyright's test
        suite with the statement removed, so the owner can say what breaks
        when offering a pull request.

Two things were left alone on purpose. The posted body lacks draft 06's
sentence saying `demo.py` is the owner's sample reduced, with `int` as the
default so that it can be told apart from `Never`; the owner can edit it in if a
reader takes the goal to mean pyright should deduce `Never` from the argument. And
with a `tuple[Shelf[Book], ...]` parameter, `()` gives `Any`, by a different
code path that the patch does not touch; it is not in the report.
