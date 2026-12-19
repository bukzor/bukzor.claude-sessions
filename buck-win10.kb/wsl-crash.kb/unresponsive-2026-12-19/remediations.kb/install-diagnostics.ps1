#Requires -RunAsAdministrator
# One UAC prompt: read admin-only evidence, arm dump-on-hang, start the 1 s perf-counter log.
# See ./manual-dump-on-hang.md and ./perf-counter-log.md.
$ErrorActionPreference = "Continue"
$out = "C:\ProgramData\crash-recorder"
New-Item -ItemType Directory -Force $out | Out-Null

"=== LiveKernelReports"
Get-ChildItem -Recurse -Force C:\Windows\LiveKernelReports -ErrorAction Continue |
  Format-Table FullName,Length,LastWriteTime -AutoSize | Out-String -Width 250

"=== CrashControl before"
(Get-ItemProperty HKLM:\SYSTEM\CurrentControlSet\Control\CrashControl).CrashDumpEnabled
Set-ItemProperty HKLM:\SYSTEM\CurrentControlSet\Control\CrashControl -Name CrashDumpEnabled -Type DWord -Value 2
Set-ItemProperty HKLM:\SYSTEM\CurrentControlSet\Services\kbdhid\Parameters -Name CrashOnCtrlScroll -Type DWord -Value 1
"=== after"
Get-ItemProperty HKLM:\SYSTEM\CurrentControlSet\Control\CrashControl | Select-Object CrashDumpEnabled | Out-String
Get-ItemProperty HKLM:\SYSTEM\CurrentControlSet\Services\kbdhid\Parameters | Select-Object CrashOnCtrlScroll | Out-String

"=== perf counter log"
logman stop crash-recorder-perf 2>$null | Out-Null
logman delete crash-recorder-perf 2>$null | Out-Null
logman create counter crash-recorder-perf -si 1 -f bincirc -max 512 -o "$out\perf" -c `
  "\Processor(*)\% DPC Time" "\Processor(*)\% Interrupt Time" "\Processor(*)\% Processor Time" "\Processor(*)\DPCs Queued/sec" `
  "\System\Processor Queue Length" "\System\Context Switches/sec" `
  "\GPU Engine(*)\Utilization Percentage" "\GPU Adapter Memory(*)\Dedicated Usage" `
  "\PhysicalDisk(*)\Avg. Disk sec/Transfer" "\PhysicalDisk(*)\Current Disk Queue Length" `
  "\Memory\Available MBytes" "\Memory\Pages/sec"
logman start crash-recorder-perf
$a = New-ScheduledTaskAction -Execute "logman.exe" -Argument "start crash-recorder-perf"
$t = New-ScheduledTaskTrigger -AtStartup
$p = New-ScheduledTaskPrincipal -UserId SYSTEM -LogonType ServiceAccount -RunLevel Highest
Register-ScheduledTask -TaskName crash-recorder-perf -Action $a -Trigger $t -Principal $p -Force | Out-Null
logman query crash-recorder-perf
