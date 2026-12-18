---
status: confirmed
evidence:
  - ../evidence.kb/2026-12-18-019-resume-from-sleep-times-vs-first-timestamp-of-each-lhm-daily-file.md
  - "LHM source at 3d331e33 (v0.9.6): MainForm.cs PowerModeChanged -> _computer.Reset(); Logger.cs CreateNewLogFile/OpenExistingLogFile"
  - "upstream PR LibreHardwareMonitor#2586 (open, 2026-10-18): Prevent creation of log files with no sensors"
  - ../evidence.kb/2026-12-18-016-lhm-daily-csvs-header-health-sensor-columns-and-row-count-all-days.md
  - ../evidence.kb/2026-12-18-007-lhm-csv-structure-2026-12-16-18-line-count-line-lengths-first-last-timestamps-per-line.md
  - ../evidence.kb/2026-12-18-012-boots-and-shutdowns-since-2026-12-16-kernel-general-12-13-kernel-power-41-42-107-6008.md
---
# The LHM crash recorder logged no sensors on 6 of 11 days, including the crash day

Healthy days have sensor identifiers in the header, such as
/lpc/nct6796dr/0/control/0. Those days are 12-08, 09, 11, 15, and 16. On the
"poisoned" days (12-10, 12, 13, 14, 17, and 18) the file holds no sensor
columns. Its header begins ",Time," and each later tick only appends another
timestamp to that header line. After a restart LHM keeps appending empty rows
to the bad file. So the 2026-12-18 crash has no sensor data at all.

Likely mechanism: the machine sleeps across midnight, and on resume
(12-17 18:59, 12-18 08:24) LHM's daily rotation opens the new day's file
before the hardware has re-enumerated. That file's header then has zero
sensors for the rest of the day. On 12-17 and 12-18 the poisoned file began
within a second of the resume. The other poisoned days were not checked
against resume times.

This is the systemic finding. The safeguard installed on 12-08 failed
silently, and nothing checked that it worked.

**2026-12-18, confirmed with the mechanism.** All 6 poisoned files begin
1-2 s after a resume that crossed midnight. All healthy files begin at 00:00
or at a fresh launch. The one same-day resume (12-11 14:32) left that day's
file intact. In the LHM source (v0.9.6), `PowerModeChanged` on Resume calls
`_computer.Reset()`, which removes every hardware group and then re-adds
them. Meanwhile the background logger thread sees a new date and calls
`CreateNewLogFile`, which walks the computer while it is empty. With zero
sensors it writes `,` and `Time,` with no newline, and each row is then
`timestamp,` with no newline either. That gives the one-line file seen on
12-17. A restart reuses the file: `OpenExistingLogFile` parses that line as
identifiers (timestamps), so no sensor ever matches and every row is
empty. That is the 12-18 file after reboot.

Why LHM resets at all: it drives sensor chips directly (Super I/O ports,
MSRs, SMBus), and that state can be lost in S3. Upstream issues #1591 and
#385 are sleep/wake sensor losses. The reset is reasonable; the logger not
coordinating with it is the bug. Upstream PR #2586 defers file creation until
sensors exist. Remedy here: ../remediations.kb/lhm-guard.md.
