---
status: likely
evidence:
  - ../evidence.kb/2026-12-19-022-blg-readability-live-circular-perf-log-copy-vs-in-progress-typeperf-bin-copy.md
  - ../evidence.kb/2026-12-19-024-blg-readability-after-the-switch-live-plain-bin-copy-and-closed-circular-file-both-via-relog.md
---
# A copy of the live circular perf log can't be read; a plain BIN log can

relog and Import-Counter both fail on a copy of the running `bincirc` file
("Unable to read counter information and data from input binary log
files"). A plain `-f BIN` log copied 12 s into a 30 s typeperf run reads
fine: 10 samples, ending 3 s before the copy. A hard reset leaves the log
exactly as open as a live copy, so the circular format would probably leave
nothing readable after the next hang. "likely" rather than confirmed: the
circular test was a copy, not a real reset, and typeperf rather than logman
wrote the BIN file. Fix: ../remediations.kb/perf-counter-log.md, the
2026-12-19 evening section.

**2026-12-19 20:51:** once the collector stopped, the same circular file read
fine: 5952 samples, 19:10:49 to 20:50:00. A copy of the new open plain-bin file
read fine too: 79 samples, ending 3 s before the copy (../evidence.kb/2026-12-19-024-*).
So "unreadable" applies only to an *open* circular file. Whether a hard reset
leaves one in that state is still untested, and the question is now moot: the
collector is plain bin.
