---
status: confirmed
evidence: [../evidence.kb/2026-12-19-017-elevated-livekernelreports-listing-arm-kernel-dump-crashonctrlscroll-start-perf-counter-log.md, ../evidence.kb/2026-12-19-000-boots-shutdowns-sleep-resume-since-2026-12-18-12-00.md, ../evidence.kb/2026-12-19-005-wer-1001-whea-display-events-since-2026-12-19-12-38-boot-full-messages.md, ../evidence.kb/2026-12-19-007-every-windows-event-log-events-written-12-29-05-12-38-58-on-2026-12-19-the-stall-window.md]
---
# No machine check, no TDR, no live-kernel watchdog report

The boot logged no WHEA 18. The two LiveKernelEvent 124 reports at 12:39 are
re-posts of the old 12-07 and 12-18 WHEA dumps. No Display 4101 and no
LiveKernelEvent 141/117 appears in any log during the stall or after. So the
GPU was not reset by TDR, or the reset never completed. "likely" rather than
confirmed: C:\Windows\LiveKernelReports needs admin to list
(../todo.kb/list-livekernelreports.md). This incident is not the sibling
incident's MCE reset: the machine did not reset itself.

**2026-12-19, confirmed:** listed as admin, LiveKernelReports has no dump from 12-19.
