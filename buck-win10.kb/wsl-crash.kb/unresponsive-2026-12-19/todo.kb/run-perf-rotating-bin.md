---
status: done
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

**Done 2026-12-19 20:50** (the user typed the command, it got split across two
lines, and the agent ran it). All four checks passed: Running, Circular: Off,
hourly segments, new perf_000001.blg (evidence.kb/2026-12-19-023-perf-rotating-bin-ps1-run-output-saved-by-tee-at-20-50-the-script-ran-elevated-so-the-output-is-reproduced-from-the-saved-copy.md); the live copy and the closed
perf-circular-20261219-2050.blg both relog (evidence.kb/2026-12-19-024-blg-readability-after-the-switch-live-plain-bin-copy-and-closed-circular-file-both-via-relog.md). lhm-guard.log has no
new lines, so the guard's perf section raised no error.
