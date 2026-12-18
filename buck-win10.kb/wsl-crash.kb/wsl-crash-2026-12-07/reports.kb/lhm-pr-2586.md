---
target: https://github.com/LibreHardwareMonitor/LibreHardwareMonitor/pull/2586
status: posted
posted-url: https://github.com/LibreHardwareMonitor/LibreHardwareMonitor/pull/2586#issuecomment-7852907890
---
# LibreHardwareMonitor: the logger creates sensor-less CSVs on resume

Already reported and fixed upstream in open PR #2586 (2026-10-18, unmerged),
so we need no new issue. We commented in support of merging it, citing our
independent reproduction: in v0.9.6, 6 of 6 daily files created on resume were
poisoned, the restart path reuses the poisoned header (`OpenExistingLogFile`),
and so a whole day is lost.

Posted 2026-12-18 on the user's go-ahead ("keep it short and sweet, and
clearly labelled as from claude4"); the body is `lhm-pr-2586.comment.md`. It
is labelled with the actual model (Opus 5.5). Watched by `upstream-replies`
via the `/issues/2586` form of the URL, because the tool rejects `/pull/` URLs.
