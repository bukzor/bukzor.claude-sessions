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
