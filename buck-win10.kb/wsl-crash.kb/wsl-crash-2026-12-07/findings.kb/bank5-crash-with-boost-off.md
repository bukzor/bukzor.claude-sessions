---
status: confirmed
evidence:
  - ../evidence.kb/2026-12-18-001-history-of-crash-marker-events-across-retained-system-log-2026-12-18.md
  - ../evidence.kb/2026-12-18-010-powercfg-qh-perfboostmode-via-cmd-exe.md
---
# A bank-5 crash occurred on 2026-12-18 with boost disabled

PERFBOOSTMODE reads 0 (Disabled) for both AC and DC after the crash. It had
been set that way since 2026-12-08 21:55, and the plan was never switched. No
direct reading from the moment of the crash exists, because the recorder was
blind (./lhm-recorder-blind-after-resume.md). The crash came 9.6 days into the
test. At the prior rate of about 1 per 18 days, a crash this early has a
probability of about 41% if boost doesn't matter, so the timing alone says
little. But the test had a preregistered kill condition: "a bank-5 crash with
boost disabled." That condition has now been met.
