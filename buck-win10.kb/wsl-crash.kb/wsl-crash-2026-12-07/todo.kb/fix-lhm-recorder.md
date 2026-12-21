---
status: done
closeout: "2026-12-21: resume path confirmed (lhm-guard healed a poisoned header at 2026-12-20 14:13:32, after the S3 resume, per ../../unresponsive-2026-12-19/environment.kb/monitoring.md), and the recorder logged 1 s rows with no gaps through the 12-21 01:29 crash (../findings.kb/crash-at-low-steady-load.md)."
---
# Make the LHM recorder survive resume from sleep, and alarm when it is blind

See ../findings.kb/lhm-recorder-blind-after-resume.md. Repair today's file now:
kill LHM, move `LibreHardwareMonitorLog-2026-12-18.csv` aside, and restart the
task (this needs UAC). For the durable fix, choose either a task triggered by
Power-Troubleshooter event 1 that waits about 30 s and then does the same
repair, or a cron/health check that flags a `,Time,` header. Verify the next
morning after an overnight sleep.

**2026-12-18:** installed and verified, except for the resume path
(../remediations.kb/lhm-guard.md). Remaining: after the next overnight
sleep, confirm that `lhm-guard.log` shows a heal shortly after the resume
(or that no file was poisoned), and that `~/.local/share/health/lhm-recorder`
says OK. Then mark this done.
