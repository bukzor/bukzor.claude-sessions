---
at: 2026-12-07T20:42:21-06:00
source: Win32_OperatingSystem.LastBootUpTime (../evidence.kb/2026-12-07-000-windows-last-boot-time-and-os-uptime.md)
confidence: observed
---
Windows boots. At 20:42:25 it logs Kernel-Power 41 (BugcheckCode 0,
PowerButtonTimestamp 0). At 20:42:28 it logs WHEA-Logger 18 (fatal MCE, APIC 4,
bank 5). The boot came 14.5 min after the 6008 timestamp. Whether that gap was
a hang followed by a manual reset is unknown.
