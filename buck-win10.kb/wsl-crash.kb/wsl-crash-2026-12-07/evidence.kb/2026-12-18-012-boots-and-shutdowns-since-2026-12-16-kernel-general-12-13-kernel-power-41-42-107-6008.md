---
captured: "2026-12-18"
method: ./2026-12-18-012-boots-and-shutdowns-since-2026-12-16-kernel-general-12-13-kernel-power-41-42-107-6008.sh
---

# Boots and shutdowns since 2026-12-16 (Kernel-General 12/13, Kernel-Power 41/42/107, 6008)

```sh
'powershell' '-Command' 'Get-WinEvent -FilterHashtable @{LogName="System"; StartTime=[datetime]"2026-12-16T00:00:00"} | Where-Object { ($_.ProviderName -eq "Microsoft-Windows-Kernel-General" -and $_.Id -in 12,13) -or ($_.ProviderName -eq "Microsoft-Windows-Kernel-Power" -and $_.Id -in 41,42,107,109,506,507) -or $_.Id -eq 6008 -or ($_.ProviderName -eq "Microsoft-Windows-Power-Troubleshooter") } | Sort-Object TimeCreated | ForEach-Object { "{0:yyyy-MM-dd HH:mm:ss} {1} {2} | {3}" -f $_.TimeCreated,$_.ProviderName,$_.Id,(($_.Message -split "`n")[0]) }'
```

```
2026-12-16 17:51:49 Microsoft-Windows-Kernel-Power 109 | The kernel power manager has initiated a shutdown transition.
2026-12-16 17:51:51 Microsoft-Windows-Kernel-General 13 | The operating system is shutting down at system time ?2026?-?12?-?16T23:51:51.430881400Z.
2026-12-16 17:53:52 Microsoft-Windows-Kernel-General 12 | The operating system started at system time ?2026?-?12?-?16T23:53:52.500000000Z.
2026-12-16 22:23:58 Microsoft-Windows-Kernel-Power 42 | The system is entering sleep.
2026-12-16 22:24:00 Microsoft-Windows-Kernel-Power 107 | The system has resumed from sleep.
2026-12-17 18:59:29 Microsoft-Windows-Power-Troubleshooter 1 | The system has returned from a low power state.
2026-12-17 22:53:36 Microsoft-Windows-Kernel-Power 42 | The system is entering sleep.
2026-12-17 22:53:37 Microsoft-Windows-Kernel-Power 107 | The system has resumed from sleep.
2026-12-18 08:24:05 Microsoft-Windows-Power-Troubleshooter 1 | The system has returned from a low power state.
2026-12-18 12:12:45 Microsoft-Windows-Kernel-General 12 | The operating system started at system time ?2026?-?12?-?18T18:12:45.500000000Z.
2026-12-18 12:12:47 Microsoft-Windows-Kernel-Power 41 | The system has rebooted without cleanly shutting down first. This error could be caused if the system stopped responding, crashed, or lost power unexpectedly.
2026-12-18 12:12:51 EventLog 6008 | The previous system shutdown at 11:59:53 AM on ?12/?18/?2026 was unexpected.
```
