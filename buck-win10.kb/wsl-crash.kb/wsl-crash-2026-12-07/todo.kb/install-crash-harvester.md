---
status: done
---
# Install the crash harvester's SYSTEM task (one UAC prompt)

`powershell ~/lib/wsl-only/crash-recorder/install.ps1` from WSL. It deploys
harvest.ps1 to `C:\ProgramData\crash-recorder\bin\`, registers task
`crash-recorder-harvest` (5 min after boot, then hourly), and runs it once,
which adds the admin-only dumps to the 14 backfilled harvests. Until then,
the next boot trips monit's `crash-harvest` alarm, and a crash's perf files
are lost after about 6 h unless `crash-harvest` is run by hand.

2026-12-21 11:26: installed (the user ran it). Its first run copied every
dump since each crash's previous boot with no upper bound, so all 14
harvests got the 12-21 WHEA report. Fixed in harvest.ps1 (version 2: a
crash's dumps are those written from its previous boot + 15 min to its own
boot + 15 min). The bad copies were moved to
`~/trash/reset-2026-12-21/misassigned-dumps/` and the manifests were reset
to the not-elevated placeholder. **Open until install.ps1 is rerun** to
deploy version 2. The installed version 1 runs hourly and would repeat the
bad copy.

Expected after the rerun: WATCHDOG-20261118-1921 and -1933 in 11-18; the
WHEA reports in 12-07, 12-18 and 12-21; none elsewhere. Only these 5 dumps
exist in LiveKernelReports. The older crashes' reports are gone, and
Minidump is empty.

2026-12-21 11:35: done. Version 2 deployed (sha256 84271E94…, same as the
checkout), and the dumps landed exactly as expected above.
