---
captured: "2026-12-18"
method: ./2026-12-18-017-system-time-changes-and-sleep-display-events-2026-12-18-08-00-12-13.sh
---

# System time changes and sleep/display events 2026-12-18 08:00-12:13

```sh
'powershell' '-Command' 'Get-WinEvent -FilterHashtable @{LogName="System"; StartTime=[datetime]"2026-12-18T08:00:00"; EndTime=[datetime]"2026-12-18T12:12:40"} | Where-Object { ($_.ProviderName -eq "Microsoft-Windows-Kernel-General" -and $_.Id -in 1,24) -or $_.ProviderName -match "Time-Service|Kernel-Power|Power-Troubleshooter" } | Sort-Object TimeCreated | ForEach-Object { "{0:yyyy-MM-dd HH:mm:ss.fff} {1} {2} | {3}" -f $_.TimeCreated,$_.ProviderName,$_.Id,(($_.Message -split "`n")[0..3] -join " / ") }; (Get-Item "$env:LOCALAPPDATA\Microsoft\WinGet\Packages\LibreHardwareMonitor.LibreHardwareMonitor_Microsoft.Winget.Source_8wekyb3d8bbwe\LibreHardwareMonitor.exe").VersionInfo | Format-List FileVersion,ProductVersion | Out-String'
```

```
2026-12-18 08:24:03.500 Microsoft-Windows-Kernel-General 1 | The system time has changed to ?2026?-?12?-?18T14:24:03.500000000Z from ?2026?-?12?-?18T04:53:37.606962700Z. / Time Delta: 34225893 ms /  / Change Reason: System time synchronized with the hardware clock.
2026-12-18 08:24:03.500 Microsoft-Windows-Kernel-Power 131 | Firmware S3 times. ResumeCount: 2, FullResume: 2096, AverageResume: 2095
2026-12-18 08:24:04.853 Microsoft-Windows-Kernel-Power 566 | The system session has transitioned from 5 to 6. /  / Reason SxTransition  / 
2026-12-18 08:24:04.857 Microsoft-Windows-Time-Service 134 | NtpClient was unable to set a manual peer to use as a time source because of DNS resolution error on 'time.windows.com,0x9'. NtpClient will try again in 15 minutes and double the reattempt interval thereafter. The error was: No such host is known. (0x80072AF9)
2026-12-18 08:24:05.019 Microsoft-Windows-Kernel-Power 566 | The system session has transitioned from 6 to 8. /  / Reason Unknown  / 
2026-12-18 08:24:05.900 Microsoft-Windows-Power-Troubleshooter 1 | The system has returned from a low power state. /  / Sleep Time: ?2026?-?12?-?18T04:53:35.812029600Z / Wake Time: ?2026?-?12?-?18T14:24:04.893557900Z
2026-12-18 08:24:47.137 Microsoft-Windows-Time-Service 37 | The time provider NtpClient is currently receiving valid time data from time.windows.com,0x9 (ntp.m|0x9|0.0.0.0:123->168.61.215.74:123).
2026-12-18 08:25:04.313 Microsoft-Windows-Kernel-General 24 | The time zone information was refreshed with exit reason 0. Current time zone bias is 360.
2026-12-18 08:25:04.313 Microsoft-Windows-Kernel-General 1 | The system time has changed to ?2026?-?12?-?18T14:25:04.313193500Z from ?2026?-?12?-?18T14:25:03.092766600Z. / Time Delta: 1220 ms /  / Change Reason: An application or system component changed the time.
2026-12-18 08:25:04.314 Microsoft-Windows-Kernel-General 24 | The time zone information was refreshed with exit reason 0. Current time zone bias is 360.
2026-12-18 08:25:04.314 Microsoft-Windows-Kernel-General 1 | The system time has changed to ?2026?-?12?-?18T14:25:04.313984000Z from ?2026?-?12?-?18T14:25:04.313394500Z. / Time Delta: 0 ms /  / Change Reason: An application or system component changed the time.


FileVersion    : 0.9.6.0
ProductVersion : 0.9.6+3d331e3370efb858411f19511373eff65a218701




```
