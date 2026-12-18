#!/usr/bin/env powershell
#Requires -RunAsAdministrator
# Crash recorder (wsl-crash-2026-12-07): LibreHardwareMonitor (winget install)
# logging all sensors every 1 s into one CSV per day, started elevated at
# logon, kept honest by lhm-guard.ps1. Idempotent. Keys are from LHM source
# (MainForm.cs). LHM rewrites its config on graceful exit, so it is killed (not
# closed) before the config edit.
$ErrorActionPreference = 'Stop'
$dir = Join-Path $env:LOCALAPPDATA 'Microsoft\WinGet\Packages\LibreHardwareMonitor.LibreHardwareMonitor_Microsoft.Winget.Source_8wekyb3d8bbwe'
$exe = Join-Path $dir 'LibreHardwareMonitor.exe'
Get-Process LibreHardwareMonitor -ErrorAction Ignore | Stop-Process -Force
Start-Sleep -Seconds 2
# loggingInterval: 0=1s 1=2s 2=5s 3=10s. 1 s costs ~120 MB/day; the guard prunes at 60 days.
@'
<?xml version="1.0" encoding="utf-8"?>
<configuration>
  <appSettings>
    <add key="logSensorsMenuItem" value="true" />
    <add key="loggingInterval" value="0" />
    <add key="logger.fileRotation" value="1" />
    <add key="startMinMenuItem" value="true" />
    <add key="minTrayMenuItem" value="true" />
    <add key="minCloseMenuItem" value="true" />
  </appSettings>
</configuration>
'@ | Set-Content -Encoding UTF8 (Join-Path $dir 'LibreHardwareMonitor.config')
$action = New-ScheduledTaskAction -Execute $exe -WorkingDirectory $dir
$trigger = New-ScheduledTaskTrigger -AtLogOn -User "$env:USERDOMAIN\$env:USERNAME"
$principal = New-ScheduledTaskPrincipal -UserId "$env:USERDOMAIN\$env:USERNAME" -LogonType Interactive -RunLevel Highest
$settings = New-ScheduledTaskSettingsSet -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries -ExecutionTimeLimit 0 -StartWhenAvailable
Register-ScheduledTask -TaskName LibreHardwareMonitor -Action $action -Trigger $trigger -Principal $principal -Settings $settings -Description 'Starts LibreHardwareMonitor at logon (crash recorder, wsl-crash-2026-12-07).' -Force | Out-Null

# Guard: runs as SYSTEM, so its installed copy must not be user-writable.
$gdir = 'C:\ProgramData\crash-recorder'
New-Item -ItemType Directory -Force $gdir | Out-Null
icacls $gdir /inheritance:r /grant:r 'SYSTEM:(OI)(CI)F' 'Administrators:(OI)(CI)F' 'Users:(OI)(CI)RX' | Out-Null
$guard = Join-Path $gdir 'lhm-guard.ps1'
Copy-Item (Join-Path $PSScriptRoot 'lhm-guard.ps1') $guard -Force
$gaction = New-ScheduledTaskAction -Execute 'powershell.exe' -Argument "-NoProfile -NonInteractive -ExecutionPolicy Bypass -File `"$guard`" -Dir `"$dir`""
$every5 = New-ScheduledTaskTrigger -Once -At (Get-Date).Date -RepetitionInterval (New-TimeSpan -Minutes 5)
$resume = Get-CimClass -Namespace Root/Microsoft/Windows/TaskScheduler -ClassName MSFT_TaskEventTrigger | New-CimInstance -ClientOnly
$resume.Enabled = $true
$resume.Delay = 'PT30S'
$resume.Subscription = '<QueryList><Query Id="0" Path="System"><Select Path="System">*[System[Provider[@Name=''Microsoft-Windows-Power-Troubleshooter''] and EventID=1]]</Select></Query></QueryList>'
$gprincipal = New-ScheduledTaskPrincipal -UserId 'SYSTEM' -LogonType ServiceAccount -RunLevel Highest
$gsettings = New-ScheduledTaskSettingsSet -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries -StartWhenAvailable -MultipleInstances IgnoreNew -ExecutionTimeLimit (New-TimeSpan -Minutes 2)
Register-ScheduledTask -TaskName LibreHardwareMonitor-guard -Action $gaction -Trigger @($every5, $resume) -Principal $gprincipal -Settings $gsettings -Description 'Heals the LHM crash recorder: restarts it if dead or stale, and moves aside a CSV poisoned on resume (LHM PR #2586). wsl-crash-2026-12-07.' -Force | Out-Null

# Keep months of WHEA / Kernel-Power history; at 20 MB System held ~4 months.
wevtutil sl System /ms:268435456
wevtutil sl Application /ms:134217728

Start-ScheduledTask -TaskName LibreHardwareMonitor-guard
Start-Sleep -Seconds 20
Get-ScheduledTask -TaskName LibreHardwareMonitor, LibreHardwareMonitor-guard | Select-Object TaskName,State | Format-Table -AutoSize
Get-Content (Join-Path $gdir 'lhm-guard.log') -ErrorAction Ignore
