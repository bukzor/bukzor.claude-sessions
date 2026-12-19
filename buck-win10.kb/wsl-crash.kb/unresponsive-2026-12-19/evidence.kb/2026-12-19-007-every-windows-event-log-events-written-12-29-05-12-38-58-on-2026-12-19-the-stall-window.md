---
captured: "2026-12-19"
method: ./2026-12-19-007-every-windows-event-log-events-written-12-29-05-12-38-58-on-2026-12-19-the-stall-window.sh
---

# Every Windows event log: events written 12:29:05-12:38:58 on 2026-12-19 (the stall window)

```sh
'powershell' '-Command' '$s=[datetime]"2026-12-19T12:29:05"; $e=[datetime]"2026-12-19T12:38:58"; Get-WinEvent -ListLog * -ErrorAction SilentlyContinue | Where-Object { $_.RecordCount -gt 0 -and $_.LastWriteTime -ge $s } | ForEach-Object { $n=$_.LogName; Get-WinEvent -FilterHashtable @{LogName=$n; StartTime=$s; EndTime=$e} -ErrorAction SilentlyContinue } | Sort-Object TimeCreated | ForEach-Object { "{0:HH:mm:ss.fff} {1} | {2} {3} | {4}" -f $_.TimeCreated,$_.LogName,$_.ProviderName,$_.Id,(($_.Message -split "`n")[0]) }'
```

Exited 1.

```
12:29:05.598 Microsoft-Windows-Kernel-PnP/Device Management | Microsoft-Windows-Kernel-PnP 1010 | Device SWD\MMDEVAPI\{0.0.0.00000000}.{f0933f69-c054-4d97-8193-c1cc76af5660} has been surprise removed as it is reported as missing on the bus.
12:29:05.619 Microsoft-Windows-Audio/Operational | Microsoft-Windows-Audio 65 | MMDevAPI: Audio device state changed
12:29:06.022 Microsoft-Windows-Audio/Operational | Microsoft-Windows-Audio 65 | MMDevAPI: Audio device state changed
12:29:06.069 Microsoft-Windows-Audio/Operational | Microsoft-Windows-Audio 65 | MMDevAPI: Audio device state changed
12:29:06.104 Microsoft-Windows-Audio/Operational | Microsoft-Windows-Audio 65 | MMDevAPI: Audio device state changed
12:29:06.137 Microsoft-Windows-Audio/Operational | Microsoft-Windows-Audio 65 | MMDevAPI: Audio device state changed
12:29:06.169 Microsoft-Windows-Audio/Operational | Microsoft-Windows-Audio 65 | MMDevAPI: Audio device state changed
12:29:06.204 Microsoft-Windows-Audio/Operational | Microsoft-Windows-Audio 65 | MMDevAPI: Audio device state changed
12:29:06.234 Microsoft-Windows-Audio/Operational | Microsoft-Windows-Audio 65 | MMDevAPI: Audio device state changed
12:29:06.267 Microsoft-Windows-Audio/Operational | Microsoft-Windows-Audio 65 | MMDevAPI: Audio device state changed
12:29:06.298 Microsoft-Windows-Audio/Operational | Microsoft-Windows-Audio 65 | MMDevAPI: Audio device state changed
12:29:06.332 Microsoft-Windows-Audio/Operational | Microsoft-Windows-Audio 65 | MMDevAPI: Audio device state changed
12:29:06.372 Microsoft-Windows-Audio/Operational | Microsoft-Windows-Audio 65 | MMDevAPI: Audio device state changed
12:29:06.410 Microsoft-Windows-Audio/Operational | Microsoft-Windows-Audio 65 | MMDevAPI: Audio device state changed
12:29:06.443 Microsoft-Windows-Audio/Operational | Microsoft-Windows-Audio 65 | MMDevAPI: Audio device state changed
12:29:06.473 Microsoft-Windows-Audio/Operational | Microsoft-Windows-Audio 65 | MMDevAPI: Audio device state changed
12:29:06.503 Microsoft-Windows-Audio/Operational | Microsoft-Windows-Audio 65 | MMDevAPI: Audio device state changed
12:29:06.549 Microsoft-Windows-Audio/Operational | Microsoft-Windows-Audio 65 | MMDevAPI: Audio device state changed
12:29:06.587 Microsoft-Windows-Audio/Operational | Microsoft-Windows-Audio 65 | MMDevAPI: Audio device state changed
12:29:06.616 Microsoft-Windows-Audio/Operational | Microsoft-Windows-Audio 65 | MMDevAPI: Audio device state changed
12:29:06.650 Microsoft-Windows-Audio/Operational | Microsoft-Windows-Audio 65 | MMDevAPI: Audio device state changed
12:29:06.679 Microsoft-Windows-Audio/Operational | Microsoft-Windows-Audio 65 | MMDevAPI: Audio device state changed
12:29:06.711 Microsoft-Windows-Audio/Operational | Microsoft-Windows-Audio 65 | MMDevAPI: Audio device state changed
12:29:06.740 Microsoft-Windows-Audio/Operational | Microsoft-Windows-Audio 65 | MMDevAPI: Audio device state changed
12:29:14.960 Microsoft-Windows-Hyper-V-VmSwitch-Operational | Microsoft-Windows-Hyper-V-VmSwitch 285 | V-Switch operation OID_GEN_STATISTICS (131334) took too long to complete. Operation Type: OID HOST VNIC. Execution time 0 ms. Queued time 0 ms. Expected execution time less than 0 ms. NicName: 45710E6B-3DA3-44A5-82B9-3ADD6B58C33C. NicFriendlyName: FSE HostVnic.    
12:29:57.743 Microsoft-Windows-AppXDeploymentServer/Operational | Microsoft-Windows-AppXDeployment-Server 471 | error 0x5: Deleting file \\?\C:\Program Files\WindowsApps\Deleted\Microsoft.GamingServices_39.119.25001.0_x64__8wekyb3d8bbwe8c67aa2a-03c6-4ae9-a45e-4b7449bd43cc\Microsoft.Xbox.Packaging.Native.dll failed.
12:29:57.743 Microsoft-Windows-AppXDeploymentServer/Operational | Microsoft-Windows-AppXDeployment-Server 471 | error 0x5: Deleting file \\?\C:\Program Files\WindowsApps\Deleted\Microsoft.GamingServices_39.119.25001.0_x64__8wekyb3d8bbwe8c67aa2a-03c6-4ae9-a45e-4b7449bd43cc\xcrdapi2.dll failed.
12:29:57.743 Microsoft-Windows-AppXDeploymentServer/Operational | Microsoft-Windows-AppXDeployment-Server 471 | error 0x12C: Deleting file \\?\C:\Program Files\WindowsApps\Deleted\Microsoft.WindowsTerminal_1.25.3131.0_x64__8wekyb3d8bbwe4132f8a6-980e-408d-addf-0e1f40f976f3\CascadiaCode.ttf failed.
12:29:57.743 Microsoft-Windows-AppXDeploymentServer/Operational | Microsoft-Windows-AppXDeployment-Server 493 | There were 3 additional files that failed to be deleted under the folder \\?\C:\Program Files\WindowsApps\Deleted.
12:29:58.728 Microsoft-Windows-Security-Mitigations/KernelMode | Microsoft-Windows-Security-Mitigations 10 | Process '\Device\HarddiskVolume3\Program Files (x86)\Steam\bin\cef\cef.win64\steamwebhelper.exe' (PID 9968) was blocked from making system calls to Win32k.sys.
12:30:01.229 Microsoft-Windows-PowerShell/Operational | Microsoft-Windows-PowerShell 40961 | PowerShell console is starting up
12:30:01.233 Microsoft-Windows-Known Folders API Service | Microsoft-Windows-KnownFolders 1002 | Error 0x80070002 occurred while verifying known folder {fdd39ad0-238f-46af-adb4-6c85480369c7} with path 'C:\WINDOWS\system32\config\systemprofile\Documents'.
12:30:01.291 Microsoft-Windows-PowerShell/Operational | Microsoft-Windows-PowerShell 53504 | Windows PowerShell has started an IPC listening thread on process: 7300 in AppDomain: DefaultAppDomain.
12:30:01.318 Windows PowerShell | PowerShell 600 | Provider "Registry" is Started. 
12:30:01.320 Windows PowerShell | PowerShell 600 | Provider "Alias" is Started. 
12:30:01.320 Windows PowerShell | PowerShell 600 | Provider "Environment" is Started. 
12:30:01.321 Windows PowerShell | PowerShell 600 | Provider "FileSystem" is Started. 
12:30:01.321 Windows PowerShell | PowerShell 600 | Provider "Function" is Started. 
12:30:01.321 Windows PowerShell | PowerShell 600 | Provider "Variable" is Started. 
12:30:01.328 Windows PowerShell | PowerShell 400 | Engine state is changed from None to Available. 
12:30:01.329 Microsoft-Windows-PowerShell/Operational | Microsoft-Windows-PowerShell 40962 | PowerShell console is ready for user input
12:30:01.455 Microsoft-Windows-AppModel-Runtime/Admin | Microsoft-Windows-AppModel-Runtime 211 | Added process 15284 to Desktop AppX container a01f57b8-fb0e-11f1-a7b7-0433c294f902 for package MicrosoftWindows.Client.CBS_1000.26100.506.0_x64__cw5n1h2txyewy.
12:30:01.723 Microsoft-Windows-PowerShell/Operational | Microsoft-Windows-PowerShell 4100 | Error Message = System error.
12:30:01.773 Windows PowerShell | PowerShell 403 | Engine state is changed from Available to Stopped. 
12:30:15.527 Microsoft-Windows-Hyper-V-VmSwitch-Operational | Microsoft-Windows-Hyper-V-VmSwitch 285 | V-Switch operation OID_GEN_STATISTICS (131334) took too long to complete. Operation Type: OID HOST VNIC. Execution time 0 ms. Queued time 0 ms. Expected execution time less than 0 ms. NicName: 45710E6B-3DA3-44A5-82B9-3ADD6B58C33C. NicFriendlyName: FSE HostVnic.    
12:31:10.994 Microsoft-Windows-Shell-Core/AppDefaults | Microsoft-Windows-Shell-Core 62445 | Migration Info: OnLoad sid: S-1-5-21-3840422290-930780824-3555845770-1003
12:31:11.010 Microsoft-Windows-Shell-Core/AppDefaults | Microsoft-Windows-Shell-Core 62445 | Migration Info: OnLoad sid: S-1-5-21-3840422290-930780824-3555845770-1003
12:32:53.710 Microsoft-Windows-Hyper-V-VmSwitch-Operational | Microsoft-Windows-Hyper-V-VmSwitch 285 | V-Switch operation OID_GEN_STATISTICS (131334) took too long to complete. Operation Type: OID HOST VNIC. Execution time 0 ms. Queued time 0 ms. Expected execution time less than 0 ms. NicName: 45710E6B-3DA3-44A5-82B9-3ADD6B58C33C. NicFriendlyName: FSE HostVnic.    
12:33:15.282 Microsoft-Windows-Security-Mitigations/KernelMode | Microsoft-Windows-Security-Mitigations 10 | Process '\Device\HarddiskVolume3\Program Files (x86)\Steam\bin\cef\cef.win64\steamwebhelper.exe' (PID 17528) was blocked from making system calls to Win32k.sys.
12:34:15.520 Microsoft-Windows-Security-Mitigations/KernelMode | Microsoft-Windows-Security-Mitigations 10 | Process '\Device\HarddiskVolume3\Program Files (x86)\Steam\bin\cef\cef.win64\steamwebhelper.exe' (PID 10908) was blocked from making system calls to Win32k.sys.
12:34:15.704 Microsoft-Windows-Shell-Core/AppDefaults | Microsoft-Windows-Shell-Core 62445 | Migration Info: OnLoad sid: S-1-5-21-3840422290-930780824-3555845770-1003
12:34:15.719 Microsoft-Windows-Shell-Core/AppDefaults | Microsoft-Windows-Shell-Core 62445 | Migration Info: OnLoad sid: S-1-5-21-3840422290-930780824-3555845770-1003
12:35:01.216 Microsoft-Windows-PowerShell/Operational | Microsoft-Windows-PowerShell 40961 | PowerShell console is starting up
12:35:01.219 Microsoft-Windows-Known Folders API Service | Microsoft-Windows-KnownFolders 1002 | Error 0x80070002 occurred while verifying known folder {fdd39ad0-238f-46af-adb4-6c85480369c7} with path 'C:\WINDOWS\system32\config\systemprofile\Documents'.
12:35:01.266 Microsoft-Windows-PowerShell/Operational | Microsoft-Windows-PowerShell 53504 | Windows PowerShell has started an IPC listening thread on process: 252 in AppDomain: DefaultAppDomain.
12:35:01.289 Windows PowerShell | PowerShell 600 | Provider "Registry" is Started. 
12:35:01.289 Windows PowerShell | PowerShell 600 | Provider "Alias" is Started. 
12:35:01.289 Windows PowerShell | PowerShell 600 | Provider "Environment" is Started. 
12:35:01.290 Windows PowerShell | PowerShell 600 | Provider "FileSystem" is Started. 
12:35:01.290 Windows PowerShell | PowerShell 600 | Provider "Function" is Started. 
12:35:01.291 Windows PowerShell | PowerShell 600 | Provider "Variable" is Started. 
12:35:01.298 Windows PowerShell | PowerShell 400 | Engine state is changed from None to Available. 
12:35:01.299 Microsoft-Windows-PowerShell/Operational | Microsoft-Windows-PowerShell 40962 | PowerShell console is ready for user input
12:35:01.636 Microsoft-Windows-PowerShell/Operational | Microsoft-Windows-PowerShell 4100 | Error Message = System error.
12:35:01.672 Windows PowerShell | PowerShell 403 | Engine state is changed from Available to Stopped. 
12:35:57.753 Microsoft-Windows-AppXDeploymentServer/Operational | Microsoft-Windows-AppXDeployment-Server 471 | error 0x5: Deleting file \\?\C:\Program Files\WindowsApps\Deleted\Microsoft.GamingServices_39.119.25001.0_x64__8wekyb3d8bbwe8c67aa2a-03c6-4ae9-a45e-4b7449bd43cc\Microsoft.Xbox.Packaging.Native.dll failed.
12:35:57.753 Microsoft-Windows-AppXDeploymentServer/Operational | Microsoft-Windows-AppXDeployment-Server 471 | error 0x5: Deleting file \\?\C:\Program Files\WindowsApps\Deleted\Microsoft.GamingServices_39.119.25001.0_x64__8wekyb3d8bbwe8c67aa2a-03c6-4ae9-a45e-4b7449bd43cc\xcrdapi2.dll failed.
12:35:57.753 Microsoft-Windows-AppXDeploymentServer/Operational | Microsoft-Windows-AppXDeployment-Server 471 | error 0x12C: Deleting file \\?\C:\Program Files\WindowsApps\Deleted\Microsoft.WindowsTerminal_1.25.3131.0_x64__8wekyb3d8bbwe4132f8a6-980e-408d-addf-0e1f40f976f3\CascadiaCode.ttf failed.
12:35:57.754 Microsoft-Windows-AppXDeploymentServer/Operational | Microsoft-Windows-AppXDeployment-Server 493 | There were 3 additional files that failed to be deleted under the folder \\?\C:\Program Files\WindowsApps\Deleted.
12:36:31.754 Microsoft-Windows-HelloForBusiness/Operational | Microsoft-Windows-HelloForBusiness 8025 | The Microsoft Passport service started successfully.
12:36:31.767 Microsoft-Windows-WebAuthN/Operational | Microsoft-Windows-WebAuthN 1070 | WebAuthN IsUserVerifyingPlatformAuthenticatorAvailale: true
12:36:31.774 Microsoft-Windows-HelloForBusiness/Operational | Microsoft-Windows-HelloForBusiness 5000 | TPM Manufacturer: AMD
12:36:47.628 Microsoft-Windows-Hyper-V-VmSwitch-Operational | Microsoft-Windows-Hyper-V-VmSwitch 285 | V-Switch operation OID_GEN_STATISTICS (131334) took too long to complete. Operation Type: OID HOST VNIC. Execution time 0 ms. Queued time 0 ms. Expected execution time less than 0 ms. NicName: 45710E6B-3DA3-44A5-82B9-3ADD6B58C33C. NicFriendlyName: FSE HostVnic.    
```
