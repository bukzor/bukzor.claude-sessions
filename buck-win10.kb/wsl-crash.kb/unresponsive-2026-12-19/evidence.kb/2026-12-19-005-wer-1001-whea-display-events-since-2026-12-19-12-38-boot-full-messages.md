---
captured: "2026-12-19"
method: ./2026-12-19-005-wer-1001-whea-display-events-since-2026-12-19-12-38-boot-full-messages.sh
---

# WER 1001 / WHEA / Display events since 2026-12-19 12:38 boot, full messages

```sh
'powershell' '-Command' 'Get-WinEvent -FilterHashtable @{LogName="Application","System"; StartTime=[datetime]"2026-12-19T12:38:00"} | Where-Object { $_.Id -eq 1001 -or $_.ProviderName -match "WHEA|Display|amdkmdag|LiveKernel" -or $_.Id -in 4101,141,117,1002 } | Sort-Object TimeCreated | ForEach-Object { "----- {0:HH:mm:ss} {1} {2} {3}" -f $_.TimeCreated,$_.LogName,$_.ProviderName,$_.Id; $_.Message }'
```

```
----- 12:39:06 System Parsec Virtual Display Driver 1
Device attached (obj: 0xfffffd100a729818, status: STATUS_SUCCESS)
----- 12:39:14 Application Windows Error Reporting 1001
Fault bucket , type 0
Event Name: LiveKernelEvent
Response: Not available
Cab Id: 0

Problem signature:
P1: 124
P2: aaaaaaaaaaaaaaaa
P3: aaaaaaaaaaaaaaaa
P4: aaaaaaaaaaaaaaaa
P5: aaaaaaaaaaaaaaaa
P6: 10_0_26300
P7: 0_0
P8: 768_1
P9: 
P10: 

Attached files:
\\?\C:\WINDOWS\LiveKernelReports\WHEA\WHEA-20261207-2042.dmp
\\?\C:\WINDOWS\SystemTemp\WER-6484-0.sysdata.xml
\\?\C:\ProgramData\Microsoft\Windows\WER\Temp\WER.ecc247b0-75a9-4901-b567-090894f6d026.tmp.xml

These files may be available here:
\\?\C:\ProgramData\Microsoft\Windows\WER\ReportQueue\Kernel_124_ed17c87664e72159f1b1dad6c3ec64f8bcd1d66_00000000_6268e9d0-5be2-46ad-8265-4680e32c8522

Analysis symbol: 
Rechecking for solution: 0
Report Id: 6268e9d0-5be2-46ad-8265-4680e32c8522
Report Status: 2051
Hashed bucket: 
Cab Guid: 0
----- 12:39:15 Application Windows Error Reporting 1001
Fault bucket , type 0
Event Name: LiveKernelEvent
Response: Not available
Cab Id: 0

Problem signature:
P1: 124
P2: aaaaaaaaaaaaaaaa
P3: aaaaaaaaaaaaaaaa
P4: aaaaaaaaaaaaaaaa
P5: aaaaaaaaaaaaaaaa
P6: 10_0_26300
P7: 0_0
P8: 768_1
P9: 
P10: 

Attached files:
\\?\C:\WINDOWS\LiveKernelReports\WHEA\WHEA-20261218-1212.dmp
\\?\C:\WINDOWS\SystemTemp\WER-5468-0.sysdata.xml
\\?\C:\ProgramData\Microsoft\Windows\WER\Temp\WER.37a2c534-3b9e-49c2-8c4d-6b8b9636f06e.tmp.xml

These files may be available here:
\\?\C:\ProgramData\Microsoft\Windows\WER\ReportQueue\Kernel_124_ed17c87664e72159f1b1dad6c3ec64f8bcd1d66_00000000_095a486f-7be4-4adc-b530-ea25f35b38cd

Analysis symbol: 
Rechecking for solution: 0
Report Id: 095a486f-7be4-4adc-b530-ea25f35b38cd
Report Status: 2049
Hashed bucket: 
Cab Guid: 0
----- 12:42:06 Application Windows Error Reporting 1001
Fault bucket , type 0
Event Name: LiveKernelEvent
Response: Not available
Cab Id: 0

Problem signature:
P1: 124
P2: aaaaaaaaaaaaaaaa
P3: aaaaaaaaaaaaaaaa
P4: aaaaaaaaaaaaaaaa
P5: aaaaaaaaaaaaaaaa
P6: 10_0_26300
P7: 0_0
P8: 768_1
P9: 
P10: 

Attached files:
\\?\C:\WINDOWS\LiveKernelReports\WHEA\WHEA-20261207-2042.dmp
\\?\C:\WINDOWS\SystemTemp\WER-6484-0.sysdata.xml
\\?\C:\ProgramData\Microsoft\Windows\WER\Temp\WER.ecc247b0-75a9-4901-b567-090894f6d026.tmp.xml

These files may be available here:
\\?\C:\ProgramData\Microsoft\Windows\WER\ReportQueue\Kernel_124_ed17c87664e72159f1b1dad6c3ec64f8bcd1d66_00000000_6268e9d0-5be2-46ad-8265-4680e32c8522

Analysis symbol: 
Rechecking for solution: 0
Report Id: 6268e9d0-5be2-46ad-8265-4680e32c8522
Report Status: 2051
Hashed bucket: 
Cab Guid: 0
----- 12:42:06 Application Windows Error Reporting 1001
Fault bucket , type 0
Event Name: LiveKernelEvent
Response: Not available
Cab Id: 0

Problem signature:
P1: 124
P2: aaaaaaaaaaaaaaaa
P3: aaaaaaaaaaaaaaaa
P4: aaaaaaaaaaaaaaaa
P5: aaaaaaaaaaaaaaaa
P6: 10_0_26300
P7: 0_0
P8: 768_1
P9: 
P10: 

Attached files:
\\?\C:\WINDOWS\LiveKernelReports\WHEA\WHEA-20261218-1212.dmp
\\?\C:\WINDOWS\SystemTemp\WER-5468-0.sysdata.xml
\\?\C:\ProgramData\Microsoft\Windows\WER\Temp\WER.37a2c534-3b9e-49c2-8c4d-6b8b9636f06e.tmp.xml

These files may be available here:
\\?\C:\ProgramData\Microsoft\Windows\WER\ReportQueue\Kernel_124_ed17c87664e72159f1b1dad6c3ec64f8bcd1d66_00000000_095a486f-7be4-4adc-b530-ea25f35b38cd

Analysis symbol: 
Rechecking for solution: 0
Report Id: 095a486f-7be4-4adc-b530-ea25f35b38cd
Report Status: 2049
Hashed bucket: 
Cab Guid: 0
----- 12:43:45 System Microsoft-Windows-HttpService 117
Delete URL group 0xFE00000020000001. Status 0x0. Process Id 0x1114 Executable path \Device\HarddiskVolume3\Windows\System32\spoolsv.exe, User S-1-5-18
----- 12:48:22 Application Windows Error Reporting 1001
Fault bucket , type 0
Event Name: LiveKernelEvent
Response: Not available
Cab Id: 0

Problem signature:
P1: 124
P2: aaaaaaaaaaaaaaaa
P3: aaaaaaaaaaaaaaaa
P4: aaaaaaaaaaaaaaaa
P5: aaaaaaaaaaaaaaaa
P6: 10_0_26300
P7: 0_0
P8: 768_1
P9: 
P10: 

Attached files:
\\?\C:\WINDOWS\LiveKernelReports\WHEA\WHEA-20261207-2042.dmp
\\?\C:\WINDOWS\SystemTemp\WER-6484-0.sysdata.xml
\\?\C:\ProgramData\Microsoft\Windows\WER\Temp\WER.ecc247b0-75a9-4901-b567-090894f6d026.tmp.xml

These files may be available here:
\\?\C:\ProgramData\Microsoft\Windows\WER\ReportQueue\Kernel_124_ed17c87664e72159f1b1dad6c3ec64f8bcd1d66_00000000_6268e9d0-5be2-46ad-8265-4680e32c8522

Analysis symbol: 
Rechecking for solution: 0
Report Id: 6268e9d0-5be2-46ad-8265-4680e32c8522
Report Status: 2051
Hashed bucket: 
Cab Guid: 0
----- 12:48:22 Application Windows Error Reporting 1001
Fault bucket , type 0
Event Name: LiveKernelEvent
Response: Not available
Cab Id: 0

Problem signature:
P1: 124
P2: aaaaaaaaaaaaaaaa
P3: aaaaaaaaaaaaaaaa
P4: aaaaaaaaaaaaaaaa
P5: aaaaaaaaaaaaaaaa
P6: 10_0_26300
P7: 0_0
P8: 768_1
P9: 
P10: 

Attached files:
\\?\C:\WINDOWS\LiveKernelReports\WHEA\WHEA-20261218-1212.dmp
\\?\C:\WINDOWS\SystemTemp\WER-5468-0.sysdata.xml
\\?\C:\ProgramData\Microsoft\Windows\WER\Temp\WER.37a2c534-3b9e-49c2-8c4d-6b8b9636f06e.tmp.xml

These files may be available here:
\\?\C:\ProgramData\Microsoft\Windows\WER\ReportQueue\Kernel_124_ed17c87664e72159f1b1dad6c3ec64f8bcd1d66_00000000_095a486f-7be4-4adc-b530-ea25f35b38cd

Analysis symbol: 
Rechecking for solution: 0
Report Id: 095a486f-7be4-4adc-b530-ea25f35b38cd
Report Status: 2049
Hashed bucket: 
Cab Guid: 0
```
