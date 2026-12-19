---
captured: "2026-12-19"
method: ./2026-12-19-000-boots-shutdowns-sleep-resume-since-2026-12-18-12-00.sh
---

# Boots, shutdowns, sleep/resume since 2026-12-18 12:00

```sh
'powershell' '-Command' 'Get-WinEvent -FilterHashtable @{LogName="System"; StartTime=[datetime]"2026-12-18T12:00:00"} | Where-Object { ($_.ProviderName -eq "Microsoft-Windows-Kernel-General" -and $_.Id -in 12,13) -or ($_.ProviderName -eq "Microsoft-Windows-Kernel-Power" -and $_.Id -in 41,42,107,109,506,507) -or $_.Id -eq 6008 -or ($_.ProviderName -eq "Microsoft-Windows-Power-Troubleshooter") -or $_.ProviderName -eq "Microsoft-Windows-WHEA-Logger" } | Sort-Object TimeCreated | ForEach-Object { "{0:yyyy-MM-dd HH:mm:ss} {1} {2} | {3}" -f $_.TimeCreated,$_.ProviderName,$_.Id,(($_.Message -split "`n")[0]) }'
```

```
2026-12-18 12:12:45 Microsoft-Windows-Kernel-General 12 | The operating system started at system time ?2026?-?12?-?18T18:12:45.500000000Z.
2026-12-18 12:12:47 Microsoft-Windows-Kernel-Power 41 | The system has rebooted without cleanly shutting down first. This error could be caused if the system stopped responding, crashed, or lost power unexpectedly.
2026-12-18 12:12:51 EventLog 6008 | The previous system shutdown at 11:59:53 AM on ?12/?18/?2026 was unexpected.
2026-12-18 12:12:52 Microsoft-Windows-WHEA-Logger 18 | A fatal hardware error has occurred.
2026-12-18 12:12:52 Microsoft-Windows-WHEA-Logger 18 | A fatal hardware error has occurred.
2026-12-18 12:12:52 Microsoft-Windows-WHEA-Logger 18 | A fatal hardware error has occurred.
2026-12-19 12:38:59 Microsoft-Windows-Kernel-General 12 | The operating system started at system time ?2026?-?12?-?19T18:38:59.500000000Z.
2026-12-19 12:39:02 Microsoft-Windows-Kernel-Power 41 | The system has rebooted without cleanly shutting down first. This error could be caused if the system stopped responding, crashed, or lost power unexpectedly.
2026-12-19 12:39:06 EventLog 6008 | The previous system shutdown at 12:12:53 PM on ?12/?19/?2026 was unexpected.
```
