---
captured: "2026-12-18"
method: ./2026-12-18-008-system-log-11-30-12-14-on-2026-12-18-sleep-resume-power-whea-level-3.sh
---

# System log 11:30-12:14 on 2026-12-18: sleep/resume, power, WHEA, level<=3

```sh
'powershell' '-Command' 'Get-WinEvent -FilterHashtable @{LogName="System"; StartTime=[datetime]"2026-12-18T11:30:00"; EndTime=[datetime]"2026-12-18T12:14:00"} | Where-Object { $_.Level -le 3 -or $_.ProviderName -match "Power|WHEA|Kernel-General|Kernel-Boot|EventLog|Sleep" } | Sort-Object TimeCreated | ForEach-Object { "{0:yyyy-MM-dd HH:mm:ss} L{1} {2} {3} | {4}" -f $_.TimeCreated,$_.Level,$_.ProviderName,$_.Id,(($_.Message -split "`n")[0..2] -join " / ") }'
```

```
2026-12-18 12:00:00 L4 EventLog 6013 | The system uptime is 151565 seconds.
2026-12-18 12:12:45 L4 Microsoft-Windows-Kernel-General 12 | The operating system started at system time ?2026?-?12?-?18T18:12:45.500000000Z.
2026-12-18 12:12:45 L4 Microsoft-Windows-Kernel-General 25 | The system time was initialized to ?2026?-?12?-?18T18:12:45.500000000Z.  /  / Loader time: ?2026?-?12?-?18T18:12:44.000000000Z
2026-12-18 12:12:45 L4 Microsoft-Windows-Kernel-Boot 153 | Virtualization-based security (policies: VBS Enabled,VSM Required,Boot Chain Signer Soft Enforced) is enabled due to VBS registry configuration.
2026-12-18 12:12:45 L4 Microsoft-Windows-Kernel-Boot 18 | There are 0x1 boot options on this system.
2026-12-18 12:12:45 L4 Microsoft-Windows-Kernel-Boot 32 | The bootmgr spent 0 ms waiting for user input.
2026-12-18 12:12:45 L4 Microsoft-Windows-Kernel-Boot 20 | The last shutdown's success status was false. The last boot's success status was true.
2026-12-18 12:12:45 L4 Microsoft-Windows-Kernel-Boot 238 | EFI time zone bias: 2047. Daylight flags: 0. Firmware time: ?2026?-?12?-?18T12:12:44.000000000Z.
2026-12-18 12:12:45 L4 Microsoft-Windows-Kernel-Boot 25 | The boot menu policy was 0x1.
2026-12-18 12:12:45 L4 Microsoft-Windows-Kernel-Boot 27 | The boot type was 0x0.
2026-12-18 12:12:45 L4 Microsoft-Windows-Kernel-Boot 30 | The firmware reported boot metrics.
2026-12-18 12:12:45 L4 Microsoft-Windows-Kernel-General 20 | The leap second configuration has been updated. / Reason: Leap second data initialized from registry during boot / Leap seconds enabled: true
2026-12-18 12:12:47 L1 Microsoft-Windows-Kernel-Power 41 | The system has rebooted without cleanly shutting down first. This error could be caused if the system stopped responding, crashed, or lost power unexpectedly.
2026-12-18 12:12:47 L3 Microsoft-Windows-Kernel-PnP 219 | The driver \Driver\WUDFRd failed to load. / Device: ROOT\DISPLAY\0000 / Status: 0xC0000365
2026-12-18 12:12:47 L4 Microsoft-Windows-Kernel-Power 172 | Connectivity state in standby: Disconnected, Reason: NIC compliance
2026-12-18 12:12:48 L4 Microsoft-Windows-Kernel-Processor-Power 55 | Processor 0 in group 0 exposes the following power management capabilities: /  / Idle state type: ACPI Idle (C) States (2 state(s))
2026-12-18 12:12:48 L4 Microsoft-Windows-Kernel-Processor-Power 55 | Processor 1 in group 0 exposes the following power management capabilities: /  / Idle state type: ACPI Idle (C) States (2 state(s))
2026-12-18 12:12:48 L4 Microsoft-Windows-Kernel-Processor-Power 55 | Processor 2 in group 0 exposes the following power management capabilities: /  / Idle state type: ACPI Idle (C) States (2 state(s))
2026-12-18 12:12:48 L4 Microsoft-Windows-Kernel-Processor-Power 55 | Processor 3 in group 0 exposes the following power management capabilities: /  / Idle state type: ACPI Idle (C) States (2 state(s))
2026-12-18 12:12:48 L4 Microsoft-Windows-Kernel-Processor-Power 55 | Processor 4 in group 0 exposes the following power management capabilities: /  / Idle state type: ACPI Idle (C) States (2 state(s))
2026-12-18 12:12:48 L4 Microsoft-Windows-Kernel-Processor-Power 55 | Processor 5 in group 0 exposes the following power management capabilities: /  / Idle state type: ACPI Idle (C) States (2 state(s))
2026-12-18 12:12:48 L4 Microsoft-Windows-Kernel-Processor-Power 55 | Processor 6 in group 0 exposes the following power management capabilities: /  / Idle state type: ACPI Idle (C) States (2 state(s))
2026-12-18 12:12:48 L4 Microsoft-Windows-Kernel-Processor-Power 55 | Processor 7 in group 0 exposes the following power management capabilities: /  / Idle state type: ACPI Idle (C) States (2 state(s))
2026-12-18 12:12:48 L4 Microsoft-Windows-Kernel-Processor-Power 55 | Processor 8 in group 0 exposes the following power management capabilities: /  / Idle state type: ACPI Idle (C) States (2 state(s))
2026-12-18 12:12:48 L4 Microsoft-Windows-Kernel-Processor-Power 55 | Processor 9 in group 0 exposes the following power management capabilities: /  / Idle state type: ACPI Idle (C) States (2 state(s))
2026-12-18 12:12:48 L4 Microsoft-Windows-Kernel-Processor-Power 55 | Processor 10 in group 0 exposes the following power management capabilities: /  / Idle state type: ACPI Idle (C) States (2 state(s))
2026-12-18 12:12:48 L4 Microsoft-Windows-Kernel-Processor-Power 55 | Processor 11 in group 0 exposes the following power management capabilities: /  / Idle state type: ACPI Idle (C) States (2 state(s))
2026-12-18 12:12:49 L4 Microsoft-Windows-Kernel-General 24 | The time zone information was refreshed with exit reason 0. Current time zone bias is 360.
2026-12-18 12:12:50 L3 e1rexpress 27 | Intel(R) I211 Gigabit Network Connection /  Network link is disconnected. / 
2026-12-18 12:12:51 L2 EventLog 6008 | The previous system shutdown at 11:59:53 AM on ?12/?18/?2026 was unexpected.
2026-12-18 12:12:51 L4 EventLog 6009 | Microsoft (R) Windows (R) 10.00. 26300  Multiprocessor Free.
2026-12-18 12:12:51 L4 EventLog 6005 | The Event log service was started.
2026-12-18 12:12:51 L4 EventLog 6013 | The system uptime is 5 seconds.
2026-12-18 12:12:52 L2 Microsoft-Windows-WHEA-Logger 18 | A fatal hardware error has occurred. /  / Reported by component: Processor Core
2026-12-18 12:12:52 L2 Microsoft-Windows-WHEA-Logger 18 | A fatal hardware error has occurred. /  / Reported by component: Processor Core
2026-12-18 12:12:52 L2 Microsoft-Windows-WHEA-Logger 18 | A fatal hardware error has occurred. /  / Reported by component: Processor Core
2026-12-18 12:12:52 L4 Microsoft-Windows-UserModePowerService 12 | Process C:\Windows\System32\DriverStore\FileRepository\u0198974.inf_amd64_dcac9659486b668a\B025819\atieclxx.exe (process ID:3216) reset policy scheme from {9897998c-92de-4669-853f-b7cd3ecb2790} to {9897998c-92de-4669-853f-b7cd3ecb2790}
2026-12-18 12:12:54 L3 Microsoft-Windows-DistributedCOM 10016 | The application-specific permission settings do not grant Local Activation permission for the COM Server application with CLSID  / {6B3B8D23-FA8D-40B9-8DBD-B950333E2C52} /  and APPID 
2026-12-18 12:12:54 L3 Microsoft-Windows-DistributedCOM 10016 | The application-specific permission settings do not grant Local Activation permission for the COM Server application with CLSID  / {6B3B8D23-FA8D-40B9-8DBD-B950333E2C52} /  and APPID 
2026-12-18 12:12:54 L2 Microsoft-Windows-Windows Firewall With Advanced Security 2042 | Config Read Failed /  / Config:	18
2026-12-18 12:12:54 L2 Microsoft-Windows-Windows Firewall With Advanced Security 2042 | Config Read Failed /  / Config:	18
2026-12-18 12:12:54 L3 Microsoft-Windows-DNS-Client 1014 | Name resolution for the name wpad timed out after none of the configured DNS servers responded. Client PID 4052.
2026-12-18 12:13:48 L3 Microsoft-Windows-DistributedCOM 10016 | The application-specific permission settings do not grant Local Activation permission for the COM Server application with CLSID  / {2593F8B9-4EAF-457C-B68A-50F6B8EA6B54} /  and APPID 
```
