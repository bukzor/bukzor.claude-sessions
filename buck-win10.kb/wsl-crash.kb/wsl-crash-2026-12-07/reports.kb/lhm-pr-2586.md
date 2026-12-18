---
target: https://github.com/LibreHardwareMonitor/LibreHardwareMonitor/pull/2586
status: draft
---
# LibreHardwareMonitor: the logger creates sensor-less CSVs on resume

Already reported and fixed upstream in open PR #2586 (2026-10-18, unmerged),
so we need no new issue. Optionally, the user could comment on the PR to
support merging it. The comment would cite independent reproduction: 6 of 6
cross-midnight resumes poisoned the daily file in v0.9.6, the restart path
reuses the poisoned header (`OpenExistingLogFile`), and so a whole day is
lost. That is an outward post: the user decides.
