---
status: open
---
# Install the crash harvester's SYSTEM task (one UAC prompt)

`powershell ~/lib/wsl-only/crash-recorder/install.ps1` from WSL. It deploys
harvest.ps1 to `C:\ProgramData\crash-recorder\bin\`, registers task
`crash-recorder-harvest` (5 min after boot, then hourly), and runs it once,
which adds the admin-only dumps to the 14 backfilled harvests. Until then,
the next boot trips monit's `crash-harvest` alarm, and a crash's perf files
are lost after about 6 h unless `crash-harvest` is run by hand.
