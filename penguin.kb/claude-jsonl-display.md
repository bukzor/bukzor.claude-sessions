---
cwd: /home/bukzor
session:
  uuid: # chronological; append your uuid when picking this entry up
    - 0e6648fc-d999-4ba7-adaf-0819e1305a75
    - 665fd2c4-4e4e-4840-894b-70d966ce7405
  started: 2026-12-13T10:20:44-06:00
  ended: null # set only when no more sessions are expected (~= about to delete this file) -- not "my conversation ended"
---
# Claude JSONL Display

`claude-jsonl-display` (now `bukzor-tools`'
`claude_code_archeology.display`) as an exact record of a session,
compact without loss. Owner's frame: the log is a frozen, repeatable record
of what happened; nothing the agent saw may be truncated or summarized away.

Done (bukzor-tools `44b6eea`, `79e106d`, `0389356`): every current record type renders
(0 UNKNOWN over 200 transcripts); attachments print every field as YAML that
reads back exactly; section labels are unique; repeated runs of >=10 lines
print as `┊≡ [412.3] L12-49` back-references (reference log 2,137k → 1,626k
chars/4 tokens; `display_test.expand` restores the full log byte-for-byte).

Done 2026-12-15 (`8a3a68c`): tree attachments show the record's `rendered`
text (what the model read) under their fields, a field repeating it as
`content: !sent L4-57`; tool inputs as exact YAML; results name their call
(`← [2.1]`). Also `99e89b2` (and template `741a345`): pytest skips `trash/`.

Open, in `~/repo/github.com/bukzor/bukzor-tools/.claude/todo.md` under
`claude-code-archeology` (the authoritative list):

- [ ] A mostly-repeated body as a diff from one earlier print (cures the
      patchwork of references a many-times-printed file becomes)
- [ ] UNKNOWN attachments in the fields-then-`rendered` layout; `rendered`
      in the dedicated formatters too
- [ ] Markdown output: owner's proposal, discussed with examples, not ruled
- [ ] Compaction summaries, hook elision, snapshot diffs, queued-input
      back-pointers, tool-description aliases, timestamps (todo.md has each)
- [ ] An uncommitted deletion of the `--expand` todo item sits in
      bukzor-tools' todo.md, author unknown (not this session's); left as is

Scratch tools: `~/trash/verify-dedup.py` (expand-equals-full sweep),
`~/trash/measure-line-run-dedup.py`, `~/trash/recent-transcripts.txt`;
`~/trash/jsonl-display-review/` (size by section kind, call/result pairing,
field-vs-sent overlap). Renders of three logs before/after are in
bukzor-tools `trash/display{,2,3}-*.txt`.
