---
status: done
requires-sudo: false
---
# Test: CPU boost disabled in the power plan (from 2026-12-08 21:55 CST)

Run on the "AMD Ryzen Balanced" plan: `powercfg /setacvalueindex SCHEME_CURRENT
SUB_PROCESSOR PERFBOOSTMODE 0`, then the same with `/setdcvalueindex`, then
`/setactive SCHEME_CURRENT`. The prior value was 2 (Aggressive). Verified two
ways: per-core `% Processor Performance` capped at 100 (it was 108 before),
and the LHM core clocks dropped from about 4190 MHz to 3543 MHz at 21:55:26.

Tests ../root-cause.kb/boost-instability-old-agesa.md. Chosen over the BIOS
update because the user has no flash drive handy.

Reading the result: before the change, game-session crashes (bank-5 plus
no-WHEA resets during play) came at about 7 per 128 days, or 1 per ~18 days.
If that rate held, the chance of 8 weeks with no crash is about 4.5%.
Therefore 8 crash-free weeks of normal play (to about 2027-02-02) supports the
hypothesis at about 95%. A bank-5 crash during the test kills it. Check with
../evidence.kb/2026-12-07-002-history-of-crash-marker-events-across-retained-system-log.sh

Revert: the same commands with `2`. Switching power plans also drops it.
Do not update the BIOS during the test window, or the result can't be attributed.

**Result 2026-12-18:** failed. A bank-5 crash occurred at 12:12 with boost
still off (../findings.kb/bank5-crash-with-boost-off.md). Boost is still
disabled as of that capture. Whether to revert it is the user's call. Boost-off
no longer tests anything, and it costs single-thread clocks. The test window is
closed, so a BIOS update no longer muddies any result.
