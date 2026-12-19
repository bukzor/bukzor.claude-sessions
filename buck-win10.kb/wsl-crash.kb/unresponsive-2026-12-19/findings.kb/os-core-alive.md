---
status: confirmed
evidence: [../evidence.kb/2026-12-19-007-every-windows-event-log-events-written-12-29-05-12-38-58-on-2026-12-19-the-stall-window.md, ../evidence.kb/2026-12-19-013-steam-gameprocess-log-abyssal-lapidary-3797790-sessions-since-2026-12-17.md, ../evidence.kb/2026-12-19-015-steam-overlay-logs-utc-18-29-18-39-12-29-12-39-cst-excluding-module-lists.md]
---
# The kernel and services stayed alive and on schedule throughout

The lhm-guard task ran exactly on its 5 min schedule (PowerShell 40961 at
12:30:01 and 12:35:01). Event logs kept writing until 12:36:47. The game quit
in an orderly way, and Steam saw it exit. So this was not a total hang or CPU
starvation. Particular calls blocked: the sampler pass, the overlay UI's frame
presentation, and (by user report) the cursor and input. That is the profile
of a contended kernel resource, not of a dead machine. The kernel was still
able to take a dump, so a manually triggered one would have worked
(../remediations.kb/manual-dump-on-hang.md).
