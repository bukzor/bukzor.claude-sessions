---
captured: "2026-12-19"
method: ./2026-12-19-006-wer-reportqueue-kernel-124-report-wer-contents.sh
---

# WER ReportQueue Kernel_124 Report.wer contents

```sh
'powershell' '-Command' 'Get-ChildItem C:\ProgramData\Microsoft\Windows\WER\ReportQueue -Directory | Where-Object Name -like "Kernel_124*" | ForEach-Object { "===== " + $_.Name; Get-ChildItem $_.FullName | Format-Table Name,Length,LastWriteTime -AutoSize | Out-String -Width 200; $w = Join-Path $_.FullName "Report.wer"; if (Test-Path $w) { Get-Content $w -Encoding Unicode | Select-String -Pattern "^(EventType|EventTime|Sig\[|DynamicSig\[|AppName|FriendlyEventName|ConsentKey|ReportDescription|Response)" } }'
```

```
===== Kernel_124_ed17c87664e72159f1b1dad6c3ec64f8bcd1d66_00000000_095a486f-7be4-4adc-b530-ea25f35b38cd
Get-ChildItem : Access to the path 'C:\ProgramData\Microsoft\Windows\WER\ReportQueue\Kernel_124_ed17c87664e72159f1b1dad
6c3ec64f8bcd1d66_00000000_095a486f-7be4-4adc-b530-ea25f35b38cd' is denied.
At line:1 char:154
+ ... orEach-Object { "===== " + $_.Name; Get-ChildItem $_.FullName | Forma ...
+                                         ~~~~~~~~~~~~~~~~~~~~~~~~~
    + CategoryInfo          : PermissionDenied: (C:\ProgramData\...30-ea25f35b38cd:String) [Get-ChildItem], Unauthoriz 
   edAccessException
    + FullyQualifiedErrorId : DirUnauthorizedAccessError,Microsoft.PowerShell.Commands.GetChildItemCommand
 
Test-Path : Access is denied
At line:1 char:301
+ ... 00; $w = Join-Path $_.FullName "Report.wer"; if (Test-Path $w) { Get- ...
+                                                      ~~~~~~~~~~~~
    + CategoryInfo          : PermissionDenied: (C:\ProgramData\...38cd\Report.wer:String) [Test-Path], UnauthorizedAc 
   cessException
    + FullyQualifiedErrorId : ItemExistsUnauthorizedAccessError,Microsoft.PowerShell.Commands.TestPathCommand
 
Get-ChildItem : Access to the path 'C:\ProgramData\Microsoft\Windows\WER\ReportQueue\Kernel_124_ed17c87664e72159f1b1dad
6c3ec64f8bcd1d66_00000000_6268e9d0-5be2-46ad-8265-4680e32c8522' is denied.
At line:1 char:154
+ ... orEach-Object { "===== " + $_.Name; Get-ChildItem $_.FullName | Forma ...
+                                         ~~~~~~~~~~~~~~~~~~~~~~~~~
    + CategoryInfo          : PermissionDenied: (C:\ProgramData\...65-4680e32c8522:String) [Get-ChildItem], Unauthoriz 
   edAccessException
    + FullyQualifiedErrorId : DirUnauthorizedAccessError,Microsoft.PowerShell.Commands.GetChildItemCommand
 
Test-Path : Access is denied
At line:1 char:301
+ ... 00; $w = Join-Path $_.FullName "Report.wer"; if (Test-Path $w) { Get- ...
+                                                      ~~~~~~~~~~~~
    + CategoryInfo          : PermissionDenied: (C:\ProgramData\...8522\Report.wer:String) [Test-Path], UnauthorizedAc 
   cessException
    + FullyQualifiedErrorId : ItemExistsUnauthorizedAccessError,Microsoft.PowerShell.Commands.TestPathCommand
 

===== Kernel_124_ed17c87664e72159f1b1dad6c3ec64f8bcd1d66_00000000_6268e9d0-5be2-46ad-8265-4680e32c8522

```
