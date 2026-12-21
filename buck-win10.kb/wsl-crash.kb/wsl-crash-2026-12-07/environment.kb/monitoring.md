# Monitoring in place (as of 2026-12-18)

- Windows already records each fatal MCE as WHEA-Logger 18 at the next boot.
  Query: ../evidence.kb/2026-12-07-002-history-of-crash-marker-events-across-retained-system-log.sh
- LibreHardwareMonitor (winget) is started at logon by scheduled task
  `LibreHardwareMonitor` (elevated). It logs all sensors every 10 s to
  `LibreHardwareMonitorLog-*.csv` beside the exe in
  `%LOCALAPPDATA%\Microsoft\WinGet\Packages\LibreHardwareMonitor.LibreHardwareMonitor_*`.
  It appends and closes per row, so the last rows before a reset survive.
  Setup: ../remediations.kb/crash-recorder-lhm.md
- HWiNFO 8.60 (winget, free) is installed for ad-hoc viewing. Its CLI logging
  is Pro-only. The user's older portable HWiNFO 7.42 still sits in
  OneDrive\Desktop\tools\hardware (left in place; removal is the user's call).

**2026-12-18: the LHM recorder is unreliable.** On 6 of 11 days the daily
CSV has no sensor columns, likely because the file is created right after a
resume from sleep (../findings.kb/lhm-recorder-blind-after-resume.md). It
recorded nothing for the 12-18 crash. Until it is fixed, check that the
CSV's header line starts with `,/lpc/`, not `,Time,`.

**2026-12-18: guarded and alarmed** (../remediations.kb/lhm-guard.md). LHM
now logs at 1 s. Task `LibreHardwareMonitor-guard` (SYSTEM) heals it, and
monit in WSL (`monit -c ~/.config/monit/buck-win10.monitrc status`) alarms if
healing fails. The System log now holds 256 MB, so WHEA history lasts years
instead of about 4 months.

After the next crash, read: the final rows of the day's LHM CSV
(`tail -n 30`, 1 s apart); `C:\ProgramData\crash-recorder\lhm-guard.log`
(was the recorder healthy?);
`C:\Windows\LiveKernelReports\WHEA\WHEA-*.dmp`; and the crash-history
capture.

**2026-12-21: verified through a crash.** The LHM CSV had 1 s rows with no
gaps up to 01:29:26, the last second before the reset. The rows written after
reboot are separated from it by a run of empty (NUL) lines. lhm-guard was
pruning perf files hourly. No MEMORY.DMP: an MCE reset writes none, and the
dump chord is for hangs only. The pre-crash perf-counter file
`perf_000015.blg` (98 MB, 01:12 to the reset) was copied to
`~/trash/reset-2026-12-21/` before the 6-file pruning could delete it. It has
not been read; 1 s counters are unlikely to discriminate an MCE.

**2026-12-21: crash depository.** `~/lib/wsl-only/crash-recorder/` (README
there) harvests each unexpected reboot into
`C:\Users\worki\AppData\Local\crash-recorder\crashes\<boot>\` (events, LHM
tail, perf files, Steam log, settings), never pruned, and logs the settings at
every boot in `config-history.jsonl`. All 14 retained unexpected boots since
2026-09-02 are backfilled. `crash-index` and `crash-mca-decode` read it.
monit's `crash-harvest` check alarms on a missed boot. The SYSTEM task that
runs it at boot is not yet installed (todo.kb/install-crash-harvester.md).
