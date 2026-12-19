---
status: done
closeout: "2026-12-19: no dump dated 12-19. WATCHDOG holds only two 2026-11-18 dumps (deadlock-crash era); WHEA holds 12-07 and 12-18. Evidence 017."
---
# List C:\Windows\LiveKernelReports as admin

Look for any WATCHDOG/ or other non-WHEA dump dated 2026-12-19 12:29-12:39. If
one exists, it overturns ../findings.kb/no-mce-no-tdr.md and probably names the
driver. One UAC prompt: `Get-ChildItem -Recurse C:\Windows\LiveKernelReports`.
