#Requires -RunAsAdministrator
# One UAC prompt. Moves crash-recorder-perf from a circular log to hourly plain
# binary files, and deploys the lhm-guard that restarts and prunes it.
# Why: a copy of the live circular .blg can't be read (relog: "Unable to read
# counter information"), while a mid-write plain BIN log reads fine up to its
# last few seconds. A hang ends in a hard reset, so the open file must be readable.
# See ./perf-counter-log.md.
$out = 'C:\ProgramData\crash-recorder'
$counters = @(
  '\Processor(*)\% DPC Time', '\Processor(*)\% Interrupt Time', '\Processor(*)\% Processor Time', '\Processor(*)\DPCs Queued/sec',
  '\System\Processor Queue Length', '\System\Context Switches/sec',
  '\GPU Engine(*)\Utilization Percentage', '\GPU Adapter Memory(*)\Dedicated Usage',
  '\PhysicalDisk(*)\Avg. Disk sec/Transfer', '\PhysicalDisk(*)\Current Disk Queue Length',
  '\Memory\Available MBytes', '\Memory\Pages/sec')
logman stop crash-recorder-perf | Out-Null
logman delete crash-recorder-perf | Out-Null
# Keep the old circular file, out of the new numbering. Once cleanly stopped,
# relog it: that shows whether a *closed* circular log is readable.
Get-ChildItem $out -Filter 'perf_*.blg' | ForEach-Object { Rename-Item $_.FullName ('perf-circular-{0:yyyyMMdd-HHmm}.blg' -f (Get-Date)) }
logman create counter crash-recorder-perf -si 1 -f bin -max 512 -cnf 01:00:00 -o "$out\perf" -c $counters
if ($LASTEXITCODE -ne 0) {
  "=== rotating create failed; restoring the circular collector"
  logman create counter crash-recorder-perf -si 1 -f bincirc -max 512 -o "$out\perf" -c $counters
}
logman start crash-recorder-perf
Copy-Item (Join-Path $PSScriptRoot '..\..\wsl-crash-2026-12-07\remediations.kb\lhm-guard.ps1') "$out\lhm-guard.ps1" -Force
Start-ScheduledTask -TaskName LibreHardwareMonitor-guard
Start-Sleep -Seconds 15
logman query crash-recorder-perf
Get-ChildItem $out | Format-Table Name,Length,LastWriteTime -AutoSize | Out-String
Get-Content "$out\lhm-guard.log" -Tail 5
