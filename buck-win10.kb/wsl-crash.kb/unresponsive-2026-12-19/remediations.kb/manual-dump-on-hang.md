---
status: done
requires-sudo: true
---
# Make a live hang dumpable: kernel dumps plus the Ctrl+ScrollLock bugcheck

> [!DRAFT] 2026-12-19, 1ee462d9, vetoable: the agent's ranking says this
> is the highest-value change. Not yet ruled on.

**Why:** the kernel stayed alive for about 9 minutes
(../findings.kb/os-core-alive.md). A dump taken in that window names every
blocked thread and the lock it waits on, which settles the root-cause
question in one shot. Today it couldn't happen: CrashDumpEnabled=3 (small)
saves only the crashing stack, and no keyboard bugcheck is armed
(../evidence.kb/2026-12-19-016-crash-dump-readiness-crashcontrol-crashonctrlscroll-pagefile-keyboard-services.md).

**Change (one UAC prompt, then a reboot):**

- `HKLM\SYSTEM\CurrentControlSet\Control\CrashControl\CrashDumpEnabled` from
  3 to 2 (kernel dump). The fixed 27 GB pagefile is ample. MEMORY.DMP is
  overwritten each time.
- `HKLM\SYSTEM\CurrentControlSet\Services\kbdhid\Parameters\CrashOnCtrlScroll`
  = 1 (DWORD). All 5 keyboards are kbdhid. If the keyboard has no Scroll Lock,
  use `Dump1Keys`/`Dump2Key` for a custom chord instead.

**Use, at the next freeze, before the power button:** hold Right Ctrl and
press Scroll Lock twice. That raises bugcheck 0xE2 MANUALLY_INITIATED_CRASH,
writes C:\Windows\MEMORY.DMP, and reboots. Analysis in WinDbg: `!analyze -v`,
`!running -ti`, `!stacks 2 dxgkrnl`, `!stacks 2 amdkmdag`, `!locks`, `!dpcs`.
A gentler option, if Task Manager opens (it did at 12:37:52): Details, then
right-click System, then "Create live kernel memory dump file". That makes a
dump without a reboot.

**Cost:** nothing at runtime. A kernel dump is a few GB on C: per use.
**Revert:** set CrashDumpEnabled back to 3, and delete CrashOnCtrlScroll.

**Installed 2026-12-19 ~13:10** by ./install-diagnostics.ps1 (approved by the user: "plan sounds good").
Read-back showed CrashDumpEnabled=2 and CrashOnCtrlScroll=1
(../evidence.kb/2026-12-19-017-elevated-livekernelreports-listing-arm-kernel-dump-crashonctrlscroll-start-perf-counter-log.md).
Both take effect at the next reboot. Not yet verified after a reboot.

**2026-12-20, at-the-freeze order, given the user's account:**

> [!DRAFT] 2026-12-20, 1ee462d9, vetoable: the ordering is the agent's.

1. Right Ctrl + Scroll Lock x2 first, even if the Num Lock LED is dead.
   The chord is caught in kbdhid, below the stalled RIT. The LED, by
   contrast, needs the RIT. Allow a minute or more: the stall delayed
   Ctrl+Alt+Del by about 90 s, and the dump itself takes time.
2. If no blue screen after about 3 min: Win+Ctrl+Shift+B, the graphics-stack
   reset. It may rescue the session, but it destroys the stuck state, so use
   it only after the dump has failed. Whether it helps is itself evidence for
   ../root-cause.kb/gpu-driver-hang.md.
3. The Task Manager live dump above is impractical. Task Manager took
   minutes to become usable.
