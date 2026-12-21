---
status: disfavored
---
# Core hangs during low-load or idle power transitions (Zen 2, old AGESA)

The system was quiet before both of the last two crashes. Multiple cores are
involved, and the signature is the EX watchdog. This matches the widely
reported Zen 2 "random reboot at idle" pattern. The usual fixes are a BIOS
update, Power Supply Idle Control = Typical Current Idle, or disabling C6.

Confirm: the crash rate drops after a BIOS update or a PSIC change. Kill: a
crash reproduces under sustained all-core load with stock settings.

**2026-12-08, disfavored:** the user was mid-match in Deadlock when it died,
and the Steam log puts every bank-5 event inside a game session
(../findings.kb/crashes-during-game-sessions.md). The machine was not idle. This
may still explain the bank-3 events, which happened outside game sessions.

**2026-12-21:** still disfavored. Six hours into a game at 15-47% CPU load
is not idle, though light load means frequent per-core C-state entry. The
idle-state reading cannot be separated from the others at 1 s sampling.
