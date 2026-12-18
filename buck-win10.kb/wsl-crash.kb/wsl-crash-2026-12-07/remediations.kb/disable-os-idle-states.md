---
status: rejected
requires-sudo: false
---
# Test: processor idle disabled in the Windows power plan (2026-12-08 16:30 CST)

`powercfg /setacvalueindex SCHEME_CURRENT SUB_PROCESSOR IDLEDISABLE 1` (and the
dc equivalent), then `/setactive SCHEME_CURRENT`, on the "AMD Ryzen Balanced"
plan. No elevation was needed. Verified: `\Processor(_Total)\% C1/C2/C3 Time`
all read 0.0. This is a diagnostic, not a fix. The cores never idle, which
costs heat and power. If no WHEA 18 appears within about 2 months (the prior
mean interval is about 3 weeks), the idle hypothesis is strongly supported.
Revert: the same commands with `0`. Caveat: switching power plans drops it.

**Reverted 2026-12-08 ~21:46 CST.** The user reported the crash happened
mid-match, so this test no longer targets the leading hypothesis, and it was
adding heat (Tctl about 68 °C at desktop). After the revert, C2 residency was
97%.
