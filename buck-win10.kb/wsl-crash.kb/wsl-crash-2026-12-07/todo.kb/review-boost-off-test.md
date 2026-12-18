---
status: done
closeout: "2026-12-18: a bank-5 crash at 12:12 with PERFBOOSTMODE still 0 ended the test; boost hypothesis refuted. LHM had no rows to read (findings.kb/lhm-recorder-blind-after-resume.md)."
---
# Around 2027-02-02, or on any new crash: read the boost-off result

Rerun the crash-history capture. Check that PERFBOOSTMODE is still 0, because
a Windows update or a plan switch can reset it. If no crash has occurred, the
boost hypothesis is supported: keep boost off until a BIOS update, then
re-enable it and watch. If a crash has occurred, read the final LHM CSV rows
and move to the power-delivery and XMP candidates.
