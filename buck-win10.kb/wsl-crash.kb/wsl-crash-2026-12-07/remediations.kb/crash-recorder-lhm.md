---
status: done
requires-sudo: true
---
# Crash recorder: LibreHardwareMonitor sensor log at 10 s

Installed with `winget install LibreHardwareMonitor.LibreHardwareMonitor`.
Settings are in `LibreHardwareMonitor.config` beside the exe (keys from LHM
source, MainForm.cs): logSensorsMenuItem=true, loggingInterval=3 (10 s),
startMinMenuItem, minTrayMenuItem, minCloseMenuItem. The logon task is
registered by ./crash-recorder-lhm.ps1 (one UAC prompt), using the same name
as LHM's own startup task. After the next crash, read the CSV's final rows
(Vcore, SoC voltage, temperatures, per-core clocks/loads).
Revert: `Unregister-ScheduledTask LibreHardwareMonitor` and `winget uninstall`.

**Fix 2026-12-08 21:50:** LHM's default rotation is PerSession (0), which
starts a new file whenever two rows are more than interval+100 ms apart. At
10 s that is nearly every row, which produced 113 fragment files in 5 h. Now
`logger.fileRotation=1` (Daily) gives one `LibreHardwareMonitorLog-YYYY-MM-DD.csv`
per day. The script kills LHM before rewriting the config, because a graceful
exit overwrites it. The fragments were moved to `fragments-2026-12-08\`
beside the exe.
