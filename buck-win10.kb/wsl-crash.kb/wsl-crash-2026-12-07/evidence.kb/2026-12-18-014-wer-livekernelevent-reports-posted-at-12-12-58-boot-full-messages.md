---
captured: "2026-12-18"
method: ./2026-12-18-014-wer-livekernelevent-reports-posted-at-12-12-58-boot-full-messages.sh
---

# WER LiveKernelEvent reports posted at 12:12:58 boot (full messages)

```sh
'powershell' '-Command' 'Get-WinEvent -FilterHashtable @{LogName="Application"; Id=1001; StartTime=[datetime]"2026-12-18T12:12:00"; EndTime=[datetime]"2026-12-18T12:14:00"} | ForEach-Object { "==== " + $_.TimeCreated; $_.Message }; Get-ChildItem "C:\ProgramData\Microsoft\Windows\WER\ReportArchive","C:\ProgramData\Microsoft\Windows\WER\ReportQueue" -Directory -ErrorAction SilentlyContinue | Where-Object { $_.LastWriteTime -gt [datetime]"2026-12-18T08:00:00" } | ForEach-Object { "---- " + $_.FullName + " " + $_.LastWriteTime }; Get-ChildItem C:\Windows\LiveKernelReports -Recurse -ErrorAction SilentlyContinue | Where-Object { $_.LastWriteTime -gt [datetime]"2026-12-01" } | Select-Object FullName,Length,LastWriteTime | Format-Table -AutoSize | Out-String -Width 220'
```

Exited 1.

```
==== 12/18/2026 12:13:00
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
==== 12/18/2026 12:12:59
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
==== 12/18/2026 12:12:59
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
Report Status: 4
Hashed bucket: 
Cab Guid: 0
==== 12/18/2026 12:12:58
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
---- C:\ProgramData\Microsoft\Windows\WER\ReportQueue\Kernel_124_ed17c87664e72159f1b1dad6c3ec64f8bcd1d66_00000000_095a486f-7be4-4adc-b530-ea25f35b38cd 12/18/2026 12:15:51
---- C:\ProgramData\Microsoft\Windows\WER\ReportQueue\Kernel_124_ed17c87664e72159f1b1dad6c3ec64f8bcd1d66_00000000_6268e9d0-5be2-46ad-8265-4680e32c8522 12/18/2026 12:15:51

```
