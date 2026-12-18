---
at: 2026-12-18T12:12:45-06:00
source: Kernel-General 12; Kernel-Power 41 (PowerButtonTimestamp=0); WHEA-Logger 18 x3 at 12:12:52 (../evidence.kb/2026-12-18-001-history-of-crash-marker-events-across-retained-system-log-2026-12-18.md)
confidence: observed
---
Windows reboots about 30-40 s after the stop. Nobody pressed the power button.
The machine logged a fatal MCE with the same signature as before: bank 5
MciStat 0xbea0000000000108 on APIC 0 and APIC 13, plus bank 22 0xbaa000000002010b
on APIC 0. WER queued LiveKernelEvent 124 with C:\Windows\LiveKernelReports\WHEA\WHEA-20261218-1212.dmp.
WSL booted at 12:12:59.
