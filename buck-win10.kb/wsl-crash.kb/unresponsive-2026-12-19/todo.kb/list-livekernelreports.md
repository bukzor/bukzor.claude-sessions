---
status: open
---
# List C:\Windows\LiveKernelReports as admin

Look for any WATCHDOG/ or other non-WHEA dump dated 2026-12-19 12:29-12:39. If
one exists, it overturns ../findings.kb/no-mce-no-tdr.md and probably names the
driver. One UAC prompt: `Get-ChildItem -Recurse C:\Windows\LiveKernelReports`.
