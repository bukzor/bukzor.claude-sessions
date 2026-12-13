---
cwd: /home/bukzor
session:
  uuid: # chronological; append your uuid when picking this entry up
    - 0e6648fc-d999-4ba7-adaf-0819e1305a75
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

Open, in `~/repo/github.com/bukzor/bukzor-tools/.claude/todo.md` under
`claude-code-archeology` (the authoritative list):

- [ ] A mostly-repeated body as a diff from one earlier print (cures the
      patchwork of references a many-times-printed file becomes)
- [ ] Compaction summaries in their own box style, not USER
- [ ] Hook elision vs the first event of each hookName
- [ ] Snapshot diffs against the previous snapshot
- [ ] Queued-input delivery pointing back to its arrival

Scratch tools: `~/trash/verify-dedup.py` (expand-equals-full sweep),
`~/trash/measure-line-run-dedup.py`, `~/trash/recent-transcripts.txt`.
