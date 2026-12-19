---
status: open
---
# Run ../remediations.kb/perf-rotating-bin.ps1 (one UAC prompt), then verify

Run it with `powershell ~/.claude/sessions.kb/buck-win10.kb/wsl-crash.kb/unresponsive-2026-12-19/remediations.kb/perf-rotating-bin.ps1`.
Then verify:

- `logman query crash-recorder-perf` shows Running, `-f bin`, and a new file.
- A copy of the *live* new file relogs: the method of
  ../evidence.kb/2026-12-19-022-blg-readability-live-circular-perf-log-copy-vs-in-progress-typeperf-bin-copy.sh
  pointed at it.
- The renamed perf-circular-*.blg, now closed, relogs. This shows whether a
  closed circular log is readable.
- lhm-guard.log shows no "perf section failed".
