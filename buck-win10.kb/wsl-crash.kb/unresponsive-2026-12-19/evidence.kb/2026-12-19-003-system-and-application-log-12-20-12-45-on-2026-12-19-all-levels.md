---
captured: "2026-12-19"
method: ./2026-12-19-003-system-and-application-log-12-20-12-45-on-2026-12-19-all-levels.sh
---

# System and Application log 12:20-12:45 on 2026-12-19, all levels

```sh
'powershell' '-Command' 'foreach ($l in "System","Application") { "=== $l"; Get-WinEvent -FilterHashtable @{LogName=$l; StartTime=[datetime]"2026-12-19T12:20:00"; EndTime=[datetime]"2026-12-19T12:45:00"} -ErrorAction SilentlyContinue | Sort-Object TimeCreated | ForEach-Object { "{0:HH:mm:ss} L{1} {2} {3} | {4}" -f $_.TimeCreated,$_.Level,$_.ProviderName,$_.Id,((($_.Message -split "`n")[0..1]) -join " ").Substring(0,[Math]::Min(220,((($_.Message -split "`n")[0..1]) -join " ").Length)) } }'
```

```
=== System
12:23:07 L4 Microsoft-Windows-WindowsUpdateClient 44 | Windows Update started downloading an update.
12:23:07 L4 Microsoft-Windows-WindowsUpdateClient 43 | Installation Started: Windows has started installing the following update: Security Intelligence Update for Microsoft Defender Antivirus - KB2267602 (Version 1.467.78.0) - Current Channel (Broad)
12:23:13 L4 Microsoft-Windows-WindowsUpdateClient 19 | Installation Successful: Windows successfully installed the following update: Security Intelligence Update for Microsoft Defender Antivirus - KB2267602 (Version 1.467.78.0) - Current Channel (Broad)
12:29:03 L4 Microsoft-Windows-Kernel-Power 566 | The system session has transitioned from 4 to 6. 
12:29:04 L4 Microsoft-Windows-IsolatedUserMode 5 | Secure Trustlet NULL Id 0 and Pid 0 started with status STATUS_SUCCESS.
12:29:04 L4 Microsoft-Windows-IsolatedUserMode 1 | Secure Trustlet \??\C:\WINDOWS\System32\NgcIso.exe Id 6 and Pid 8612 started with status STATUS_SUCCESS.
12:38:59 L4 Microsoft-Windows-Kernel-General 12 | The operating system started at system time ?2026?-?12?-?19T18:38:59.500000000Z.
12:38:59 L4 Microsoft-Windows-Kernel-General 25 | The system time was initialized to ?2026?-?12?-?19T18:38:59.500000000Z.  
12:38:59 L4 Microsoft-Windows-Kernel-Boot 153 | Virtualization-based security (policies: VBS Enabled,VSM Required,Boot Chain Signer Soft Enforced) is enabled due to VBS registry configuration.
12:38:59 L4 Microsoft-Windows-Kernel-Boot 18 | There are 0x1 boot options on this system.
12:38:59 L4 Microsoft-Windows-Kernel-Boot 32 | The bootmgr spent 0 ms waiting for user input.
12:38:59 L4 Microsoft-Windows-Kernel-Boot 20 | The last shutdown's success status was false. The last boot's success status was true.
12:38:59 L4 Microsoft-Windows-Kernel-Boot 238 | EFI time zone bias: 2047. Daylight flags: 0. Firmware time: ?2026?-?12?-?19T12:38:58.000000000Z.
12:38:59 L4 Microsoft-Windows-Kernel-Boot 25 | The boot menu policy was 0x1.
12:38:59 L4 Microsoft-Windows-Kernel-Boot 27 | The boot type was 0x0.
12:38:59 L4 Microsoft-Windows-Hyper-V-Hypervisor 1 | Hypervisor successfully started.
12:38:59 L4 Microsoft-Windows-Hyper-V-Hypervisor 2 | Hypervisor scheduler type is 0x4.
12:38:59 L4 Microsoft-Windows-Hyper-V-Hypervisor 129 | Hypervisor initialized I/O remapping. 
12:38:59 L4 Microsoft-Windows-Hyper-V-Hypervisor 156 | Hypervisor configured mitigations for CVE-2018-3646 for virtual machines. 
12:38:59 L4 Microsoft-Windows-Hyper-V-Hypervisor 165 | Hypervisor configured mitigations for CVE-2019-11091, CVE-2018-12126, CVE-2018-12127, CVE-2018-12130 for virtual machines. 
12:38:59 L4 Microsoft-Windows-IsolatedUserMode 3 | Secure Kernel started with status STATUS_SUCCESS and flags 82976.
12:38:59 L4 Microsoft-Windows-Kernel-Boot 30 | The firmware reported boot metrics.
12:38:59 L4 Microsoft-Windows-Kernel-General 20 | The leap second configuration has been updated. Reason: Leap second data initialized from registry during boot
12:39:00 L4 Microsoft-Windows-HAL 16 | IOMMU fault reporting has been initialized.
12:39:01 L4 Microsoft-Windows-FilterManager 6 | File System Filter 'FileInfo' (10.0, ?2093?-?04?-?01T19:29:43.000000000Z) has successfully loaded and registered with Filter Manager.
12:39:01 L4 Microsoft-Windows-FilterManager 6 | File System Filter 'Wof' (10.0, ?2069?-?07?-?21T14:23:54.000000000Z) has successfully loaded and registered with Filter Manager.
12:39:01 L4 Microsoft-Windows-FilterManager 6 | File System Filter 'WdFilter' (10.0, ?1996?-?05?-?21T00:53:52.000000000Z) has successfully loaded and registered with Filter Manager.
12:39:01 L4 Microsoft-Windows-Ntfs 98 | Volume C: (\Device\HarddiskVolume3) is healthy.  No action is needed.
12:39:01 L4 Microsoft-Windows-FilterManager 6 | File System Filter 'FileCrypt' (10.0, ?2023?-?02?-?01T16:02:10.000000000Z) has successfully loaded and registered with Filter Manager.
12:39:01 L4 Microsoft-Windows-FilterManager 6 | File System Filter 'UCPD' (10.0, ?1980?-?07?-?14T18:09:11.000000000Z) has successfully loaded and registered with Filter Manager.
12:39:02 L4 VfpExt 7036 | The  service entered the Driver load complete state.
12:39:02 L4 VfpExt 7036 | The  service entered the Driver load start state.
12:39:02 L4 Microsoft-Windows-FilterManager 6 | File System Filter 'npsvctrig' (10.0, ?2089?-?05?-?06T16:52:11.000000000Z) has successfully loaded and registered with Filter Manager.
12:39:02 L1 Microsoft-Windows-Kernel-Power 41 | The system has rebooted without cleanly shutting down first. This error could be caused if the system stopped responding, crashed, or lost power unexpectedly.
12:39:02 L4 Microsoft-Windows-DriverFrameworks-UserMode 10118 | UMDF reflector is unable to connect to service control manager (SCM). This is expected during boot, when SCM has not started yet. Will retry when it starts.
12:39:02 L4 Microsoft-Windows-Kernel-Power 172 | Connectivity state in standby: Disconnected, Reason: NIC compliance
12:39:02 L4 Microsoft-Windows-Kernel-General 16 | The access history in hive \SystemRoot\System32\Config\SAM was cleared updating 66 keys and creating 9 modified pages.
12:39:02 L4 Microsoft-Windows-Kernel-General 16 | The access history in hive \SystemRoot\System32\Config\SECURITY was cleared updating 99 keys and creating 6 modified pages.
12:39:02 L3 Microsoft-Windows-Kernel-PnP 219 | The driver \Driver\WUDFRd failed to load. Device: ROOT\DISPLAY\0000
12:39:02 L4 Microsoft-Windows-Kernel-General 16 | The access history in hive \SystemRoot\System32\Config\DEFAULT was cleared updating 823 keys and creating 147 modified pages.
12:39:02 L4 Microsoft-Windows-Hyper-V-VmSwitch 277 | vmswitch.sys build 26100.amd64.ge_release_svc_prod1, debug false, official true, Dec  4 2026 22:24:40
12:39:02 L4 Microsoft-Windows-Hyper-V-VmSwitch 292 | RSC offload modified for Port 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 (Friendly Name: FSE Switch) Previous: Disabled, Current: Enabled. Reason: Port create
12:39:02 L4 Microsoft-Windows-Hyper-V-VmSwitch 67 | Port 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 (Friendly Name: FSE Switch) successfully created on switch 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 (Friendly Name: FSE Switch).
12:39:02 L4 Microsoft-Windows-Hyper-V-VmSwitch 291 | RSC offload modified for NIC 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 (Friendly Name: FSE Switch) Previous IPv4: Disabled, Current IPv4: Disabled, Previous IPv6: Disabled, Current IPv6: Disabled. Reason: NIC create
12:39:02 L4 Microsoft-Windows-Hyper-V-VmSwitch 233 | The operation 'Create' succeeded on nic 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 (Friendly Name: FSE Switch), Instance Id {00000000-0000-0000-0000-000000000000}.
12:39:02 L4 Microsoft-Windows-Hyper-V-VmSwitch 232 | NIC 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 (Friendly Name: FSE Switch) successfully connected to port 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 (Friendly Name: FSE Switch) on switch 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0(Friendly
12:39:02 L4 Microsoft-Windows-Hyper-V-VmSwitch 9 | Switch 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 (Friendly Name: FSE Switch) successfully initialized.
12:39:02 L4 Microsoft-Windows-Hyper-V-VmSwitch 292 | RSC offload modified for Port 45710E6B-3DA3-44A5-82B9-3ADD6B58C33C (Friendly Name: Host Vnic 45710E6B-3DA3-44A5-82B9-3ADD6B58C33C) Previous: Disabled, Current: Enabled. Reason: Port create
12:39:02 L4 Microsoft-Windows-Hyper-V-VmSwitch 264 | Internal or External Port 45710E6B-3DA3-44A5-82B9-3ADD6B58C33C (Friendly Name: Host Vnic 45710E6B-3DA3-44A5-82B9-3ADD6B58C33C) successfully created on switch 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 (Friendly Name: FSE Switc
12:39:02 L4 Microsoft-Windows-Hyper-V-VmSwitch 291 | RSC offload modified for NIC 45710E6B-3DA3-44A5-82B9-3ADD6B58C33C (Friendly Name: FSE HostVnic) Previous IPv4: Disabled, Current IPv4: Disabled, Previous IPv6: Disabled, Current IPv6: Disabled. Reason: NIC create
12:39:02 L4 Microsoft-Windows-Hyper-V-VmSwitch 233 | The operation 'Create' succeeded on nic 45710E6B-3DA3-44A5-82B9-3ADD6B58C33C (Friendly Name: FSE HostVnic), Instance Id {00000000-0000-0000-0000-000000000000}.
12:39:02 L4 Microsoft-Windows-Hyper-V-VmSwitch 291 | RSC offload modified for NIC 45710E6B-3DA3-44A5-82B9-3ADD6B58C33C (Friendly Name: FSE HostVnic) Previous IPv4: Disabled, Current IPv4: Disabled, Previous IPv6: Disabled, Current IPv6: Disabled. Reason: NIC start
12:39:02 L4 Microsoft-Windows-Hyper-V-VmSwitch 7 | Miniport NIC 45710E6B-3DA3-44A5-82B9-3ADD6B58C33C (Friendly Name: FSE HostVnic) successfully initialized.
12:39:02 L4 Microsoft-Windows-Hyper-V-VmSwitch 232 | NIC 45710E6B-3DA3-44A5-82B9-3ADD6B58C33C (Friendly Name: FSE HostVnic) successfully connected to port 45710E6B-3DA3-44A5-82B9-3ADD6B58C33C (Friendly Name: Host Vnic 45710E6B-3DA3-44A5-82B9-3ADD6B58C33C) on switch 30BE601
12:39:02 L4 Microsoft-Windows-Hyper-V-VmSwitch 5 | Miniport NIC 45710E6B-3DA3-44A5-82B9-3ADD6B58C33C (Friendly Name: FSE HostVnic) successfully enabled
12:39:02 L4 Microsoft-Windows-Kernel-General 16 | The access history in hive \Device\HarddiskVolume1\EFI\Microsoft\Boot\BCD was cleared updating 131 keys and creating 9 modified pages.
12:39:02 L4 Microsoft-Windows-Ntfs 98 | Volume D: (\Device\HarddiskVolume6) is healthy.  No action is needed.
12:39:02 L4 Microsoft-Windows-Kernel-General 16 | The access history in hive \Device\HarddiskVolume1\EFI\Microsoft\Boot\BCD was cleared updating 131 keys and creating 9 modified pages.
12:39:02 L4 Microsoft-Windows-Kernel-General 16 | The access history in hive \Device\HarddiskVolume1\EFI\Microsoft\Boot\BCD was cleared updating 131 keys and creating 9 modified pages.
12:39:02 L4 Microsoft-Windows-Ntfs 98 | Volume \\?\Volume{379bb496-ef9c-4766-91de-25c8207d356e} (\Device\HarddiskVolume4) is healthy.  No action is needed.
12:39:02 L4 Microsoft-Windows-Kernel-General 16 | The access history in hive \Device\HarddiskVolume1\EFI\Microsoft\Boot\BCD was cleared updating 131 keys and creating 9 modified pages.
12:39:02 L4 Microsoft-Windows-Kernel-Processor-Power 55 | Processor 0 in group 0 exposes the following power management capabilities: 
12:39:02 L4 Microsoft-Windows-Kernel-Processor-Power 55 | Processor 1 in group 0 exposes the following power management capabilities: 
12:39:02 L4 Microsoft-Windows-Kernel-Processor-Power 55 | Processor 2 in group 0 exposes the following power management capabilities: 
12:39:02 L4 Microsoft-Windows-Kernel-Processor-Power 55 | Processor 3 in group 0 exposes the following power management capabilities: 
12:39:02 L4 Microsoft-Windows-Kernel-Processor-Power 55 | Processor 4 in group 0 exposes the following power management capabilities: 
12:39:02 L4 Microsoft-Windows-Kernel-Processor-Power 55 | Processor 5 in group 0 exposes the following power management capabilities: 
12:39:02 L4 Microsoft-Windows-Kernel-Processor-Power 55 | Processor 6 in group 0 exposes the following power management capabilities: 
12:39:02 L4 Microsoft-Windows-Kernel-Processor-Power 55 | Processor 7 in group 0 exposes the following power management capabilities: 
12:39:02 L4 Microsoft-Windows-Kernel-Processor-Power 55 | Processor 8 in group 0 exposes the following power management capabilities: 
12:39:02 L4 Microsoft-Windows-Kernel-Processor-Power 55 | Processor 9 in group 0 exposes the following power management capabilities: 
12:39:02 L4 Microsoft-Windows-Kernel-Processor-Power 55 | Processor 10 in group 0 exposes the following power management capabilities: 
12:39:02 L4 VfpExt 7036 | The  service entered the Filter restart start state.
12:39:02 L4 VfpExt 7036 | The  service entered the Filter restart complete state.
12:39:02 L4 VfpExt 7036 | The  service entered the Filter attach complete state.
12:39:02 L4 VfpExt 7036 | The  service entered the Filter attach start state.
12:39:02 L4 Microsoft-Windows-Kernel-Processor-Power 55 | Processor 11 in group 0 exposes the following power management capabilities: 
12:39:02 L4 Netwtw04 7036 | The \Device\NDMP3 service entered the Intel(R) Dual Band Wireless-AC 3168 state.
12:39:02 L4 Netwtw04 7010 | 7010 - driver enabled (miniport init)
12:39:02 L4 Netwtw04 7012 | 7012 - radio OFF
12:39:03 L4 Microsoft-Windows-Kernel-General 16 | The access history in hive \Device\HarddiskVolume1\EFI\Microsoft\Boot\BCD was cleared updating 131 keys and creating 9 modified pages.
12:39:03 L4 Microsoft-Windows-Kernel-General 15 | Hive \SystemRoot\System32\Config\SOFTWARE was reorganized with a starting size of 96714752 bytes and an ending size of 90828800 bytes.
12:39:03 L4 Microsoft-Windows-Kernel-General 24 | The time zone information was refreshed with exit reason 0. Current time zone bias is 360.
12:39:03 L4 Microsoft-Windows-Kernel-General 16 | The access history in hive \Device\HarddiskVolume1\EFI\Microsoft\Boot\BCD was cleared updating 131 keys and creating 9 modified pages.
12:39:04 L4 BTHUSB 18 | Windows cannot store Bluetooth authentication codes (link keys) on the local adapter. Bluetooth keyboards might not work in the system BIOS during startup.
12:39:04 L3 e1rexpress 27 | Intel(R) I211 Gigabit Network Connection  Network link is disconnected.
12:39:05 L4 Microsoft-Windows-Wininit 19 | Virtualization Based Security new timer creation status 
12:39:05 L4 Microsoft-Windows-Wininit 25 | Boot App Anti-Rollback: Previous timer resumed with status: 
12:39:05 L4 Microsoft-Windows-Wininit 23 | Boot App Anti-Rollback: Initialize Completed with status: HRESULT: The operation completed successfully.
12:39:05 L4 Microsoft-Windows-Wininit 14 | Credential Guard configuration: 
12:39:05 L4 Microsoft-Windows-IsolatedUserMode 5 | Secure Trustlet NULL Id 0 and Pid 0 started with status STATUS_SUCCESS.
12:39:05 L4 Microsoft-Windows-IsolatedUserMode 1 | Secure Trustlet \??\C:\WINDOWS\system32\lsaiso.exe Id 1 and Pid 1340 started with status STATUS_SUCCESS.
12:39:05 L4 Microsoft-Windows-Wininit 18 | VBS Key Isolation was started and will protect VSM-isolated keys.
12:39:05 L4 Microsoft-Windows-Wininit 12 | LSASS.exe was started as a protected process with level: 4.
12:39:05 L4 LsaSrv 6156 | Credential Guard auto enablement status. 
12:39:05 L4 Microsoft-Windows-IsolatedUserMode 5 | Secure Trustlet NULL Id 0 and Pid 0 started with status STATUS_SUCCESS.
12:39:05 L4 Microsoft-Windows-Directory-Services-SAM 16962 | Remote calls to the SAM database are being restricted using the default security descriptor: O:SYG:SYD:(A;;RC;;;BA). For more information please see http://go.microsoft.com/fwlink/?LinkId=787651.
12:39:05 L4 Microsoft-Windows-Directory-Services-SAM 16977 | The domain is configured with the following minimum password length-related settings. 
12:39:05 L4 Microsoft-Windows-Directory-Services-SAM 16983 | The security account manager is now logging periodic summary events for remote clients that call legacy password change or set RPC methods. 
12:39:05 L4 Microsoft-Windows-Kernel-General 16 | The access history in hive \??\C:\WINDOWS\ServiceProfiles\LocalService\NTUSER.DAT was cleared updating 137 keys and creating 20 modified pages.
12:39:06 L4 Microsoft-Windows-Kernel-General 16 | The access history in hive \??\C:\WINDOWS\ServiceProfiles\NetworkService\NTUSER.DAT was cleared updating 172 keys and creating 22 modified pages.
12:39:06 L4 Parsec Virtual Display Driver 1 | Device attached (obj: 0xfffffd100a729818, status: STATUS_SUCCESS)
12:39:06 L4 Microsoft-Windows-Kernel-General 16 | The access history in hive \SystemRoot\System32\Config\BBI was cleared updating 233 keys and creating 66 modified pages.
12:39:06 L4 Microsoft-Windows-FilterManager 6 | File System Filter 'bfs' (10.0, ?2006?-?08?-?17T04:10:05.000000000Z) has successfully loaded and registered with Filter Manager.
12:39:06 L4 Microsoft-Windows-FilterManager 6 | File System Filter 'wcifs' (10.0, ?2070?-?05?-?13T19:26:18.000000000Z) has successfully loaded and registered with Filter Manager.
12:39:06 L4 Microsoft-Windows-FilterManager 6 | File System Filter 'luafv' (10.0, ?2028?-?11?-?17T17:57:19.000000000Z) has successfully loaded and registered with Filter Manager.
12:39:06 L4 Microsoft-Windows-Kernel-General 16 | The access history in hive \SystemRoot\System32\Config\bbimigrate\BBI was cleared updating 1 keys and creating 1 modified pages.
12:39:06 L4 Microsoft-Windows-FilterManager 6 | File System Filter 'CldFlt' (10.0, ?2093?-?11?-?15T01:23:54.000000000Z) has successfully loaded and registered with Filter Manager.
12:39:06 L4 Microsoft-Windows-FilterManager 1 | File System Filter 'CldFlt' (Version 10.0, ?2093?-?11?-?15T01:23:54.000000000Z) unloaded successfully.
12:39:06 L4 Microsoft-Windows-FilterManager 6 | File System Filter 'CldFlt' (10.0, ?2093?-?11?-?15T01:23:54.000000000Z) has successfully loaded and registered with Filter Manager.
12:39:06 L4 Microsoft-Windows-FilterManager 6 | File System Filter 'UnionFS' (10.0, ?2088?-?09?-?07T05:27:24.000000000Z) has successfully loaded and registered with Filter Manager.
12:39:06 L4 Microsoft-Windows-FilterManager 6 | File System Filter 'storqosflt' (10.0, ?2067?-?11?-?03T12:36:41.000000000Z) has successfully loaded and registered with Filter Manager.
12:39:06 L4 Microsoft-Windows-FilterManager 6 | File System Filter 'bindflt' (10.0, ?1979?-?09?-?10T19:07:17.000000000Z) has successfully loaded and registered with Filter Manager.
12:39:06 L2 EventLog 6008 | The previous system shutdown at 12:12:53 PM on ?12/?19/?2026 was unexpected.
12:39:06 L4 EventLog 6009 | Microsoft (R) Windows (R) 10.00. 26300  Multiprocessor Free.
12:39:06 L4 EventLog 6005 | The Event log service was started.
12:39:06 L4 EventLog 6013 | The system uptime is 6 seconds.
12:39:06 L4 Microsoft-Windows-Dhcp-Client 50036 | DHCPv4 client service is started
12:39:06 L4 Microsoft-Windows-Dhcp-Client 50103 | DHCPv4 client registered for shutdown notification
12:39:06 L4 Microsoft-Windows-Dhcp-Client 50036 | DHCPv4 client service is started
12:39:06 L4 Microsoft-Windows-DHCPv6-Client 51046 | DHCPv6 client service is started
12:39:06 L4 Microsoft-Windows-HttpService 112 | Attempted to reserve URL http://*:5357/. Status 0x0. Process Id 0x4 Executable path , User S-1-5-18
12:39:06 L4 Microsoft-Windows-HttpService 112 | Attempted to reserve URL http://+:80/Temporary_Listen_Addresses/. Status 0x0. Process Id 0x4 Executable path , User S-1-5-18
12:39:06 L4 Microsoft-Windows-HttpService 112 | Attempted to reserve URL https://*:5358/. Status 0x0. Process Id 0x4 Executable path , User S-1-5-18
12:39:06 L4 Microsoft-Windows-HttpService 112 | Attempted to reserve URL http://*:2869/. Status 0x0. Process Id 0x4 Executable path , User S-1-5-18
12:39:06 L4 Microsoft-Windows-HttpService 112 | Attempted to reserve URL https://+:5986/wsman/. Status 0x0. Process Id 0x4 Executable path , User S-1-5-18
12:39:06 L4 Microsoft-Windows-HttpService 112 | Attempted to reserve URL http://+:47001/wsman/. Status 0x0. Process Id 0x4 Executable path , User S-1-5-18
12:39:06 L4 Microsoft-Windows-HttpService 112 | Attempted to reserve URL http://+:5985/wsman/. Status 0x0. Process Id 0x4 Executable path , User S-1-5-18
12:39:06 L4 Microsoft-Windows-HttpService 112 | Attempted to reserve URL http://+:3387/rdp/. Status 0x0. Process Id 0x4 Executable path , User S-1-5-18
12:39:06 L4 Microsoft-Windows-HttpService 112 | Attempted to reserve URL http://+:10247/apps/. Status 0x0. Process Id 0x4 Executable path , User S-1-5-18
12:39:06 L4 Microsoft-Windows-HttpService 112 | Attempted to reserve URL https://+:10245/WMPNSSv4/. Status 0x0. Process Id 0x4 Executable path , User S-1-5-18
12:39:06 L4 Microsoft-Windows-HttpService 112 | Attempted to reserve URL http://+:10243/WMPNSSv4/. Status 0x0. Process Id 0x4 Executable path , User S-1-5-18
12:39:06 L4 Microsoft-Windows-HttpService 112 | Attempted to reserve URL https://+:3392/rdp/. Status 0x0. Process Id 0x4 Executable path , User S-1-5-18
12:39:06 L4 Microsoft-Windows-HttpService 112 | Attempted to reserve URL https://+:443/sra_{BA195980-CD49-458b-9E23-C84EE0ADCD75}/. Status 0x0. Process Id 0x4 Executable path , User S-1-5-18
12:39:06 L4 Microsoft-Windows-HttpService 112 | Attempted to reserve URL http://+:10246/MDEServer/. Status 0x0. Process Id 0x4 Executable path , User S-1-5-18
12:39:07 L4 Microsoft-Windows-Hyper-V-VmSwitch 234 | NIC 45710E6B-3DA3-44A5-82B9-3ADD6B58C33C successfully disconnected from port .
12:39:07 L4 Microsoft-Windows-Hyper-V-VmSwitch 233 | The operation 'Delete' succeeded on nic 45710E6B-3DA3-44A5-82B9-3ADD6B58C33C (Friendly Name: FSE HostVnic), Instance Id {fd41d6e8-124c-41dd-aaec-6fdda0340773}.
12:39:07 L4 Microsoft-Windows-Hyper-V-VmSwitch 69 | Port 45710E6B-3DA3-44A5-82B9-3ADD6B58C33C (Friendly Name: Host Vnic 45710E6B-3DA3-44A5-82B9-3ADD6B58C33C) successfully deleted - switch 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 (Friendly Name: FSE Switch).
12:39:07 L4 Microsoft-Windows-Hyper-V-VmSwitch 71 | Delete complete for port 45710E6B-3DA3-44A5-82B9-3ADD6B58C33C (Friendly Name: Host Vnic 45710E6B-3DA3-44A5-82B9-3ADD6B58C33C).
12:39:07 L4 VfpExt 7036 | The  service entered the Filter detach start state.
12:39:07 L4 VfpExt 7036 | The  service entered the Filter pause start state.
12:39:07 L4 VfpExt 7036 | The  service entered the Filter pause complete state.
12:39:07 L4 VfpExt 7036 | The  service entered the Filter detach complete state.
12:39:07 L4 Microsoft-Windows-UserModePowerService 12 | Process C:\Windows\System32\DriverStore\FileRepository\u0198974.inf_amd64_dcac9659486b668a\B025819\atieclxx.exe (process ID:3132) reset policy scheme from {9897998c-92de-4669-853f-b7cd3ecb2790} to {9897998c-92de-4669-853
12:39:07 L4 Microsoft-Windows-Hyper-V-VmSwitch 234 | NIC 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 successfully disconnected from port 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0.
12:39:07 L4 Microsoft-Windows-Hyper-V-VmSwitch 69 | Port 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 (Friendly Name: FSE Switch) successfully deleted - switch 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 (Friendly Name: FSE Switch).
12:39:07 L4 Microsoft-Windows-Hyper-V-VmSwitch 71 | Delete complete for port 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 (Friendly Name: FSE Switch).
12:39:07 L4 Microsoft-Windows-Hyper-V-VmSwitch 233 | The operation 'Delete' succeeded on nic 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 (Friendly Name: FSE Switch), Instance Id {00000000-0000-0000-0000-000000000000}.
12:39:07 L4 Microsoft-Windows-Hyper-V-VmSwitch 62 | Switch 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 (Friendly Name: FSE Switch) successfully deleted.
12:39:07 L4 Microsoft-Windows-IsolatedUserMode 5 | Secure Trustlet NULL Id 0 and Pid 0 started with status STATUS_SUCCESS.
12:39:07 L4 Microsoft-Windows-IsolatedUserMode 1 | Secure Trustlet \??\C:\WINDOWS\System32\NgcIso.exe Id 6 and Pid 2860 started with status STATUS_SUCCESS.
12:39:08 L4 Microsoft-Windows-TPM-WMI 1041 | Pre-attestation health check detailed information: {"Version":2,"HealthStatus":"Attestable","Required":[{"Field":"TpmPresent","Value":true,"DesiredValue":true},{"Field":"TpmMeetsMinimumVersion","Value":true,"DesiredValue
12:39:08 L4 Microsoft-Windows-TPM-WMI 1038 | Pre-attestation health checks confirm that the device is expected to pass attestation.  Please see C:\WINDOWS\Logs\MeasuredBoot\0000000218-0000000000.json for detailed information on what checks were made.
12:39:08 L4 Microsoft-Windows-Winlogon 7001 | User Logon Notification for Customer Experience Improvement Program
12:39:08 L4 Microsoft-Windows-Kernel-General 15 | Hive \??\C:\Users\worki\ntuser.dat was reorganized with a starting size of 14569472 bytes and an ending size of 13996032 bytes.
12:39:08 L4 e1rexpress 32 | Intel(R) I211 Gigabit Network Connection  Network link has been established at 1Gbps full duplex.
12:39:08 L4 Microsoft-Windows-Kernel-General 16 | The access history in hive \??\C:\Users\worki\AppData\Local\Microsoft\Windows\UsrClass.dat was cleared updating 13693 keys and creating 1276 modified pages.
12:39:09 L4 Service Control Manager 7026 | The following boot-start or system-start driver(s) did not load:  dam
12:39:09 L4 Microsoft-Windows-WLAN-AutoConfig 4000 | WLAN AutoConfig service has successfully started. 
12:39:09 L4 Microsoft-Windows-WLAN-AutoConfig 10001 | WLAN Extensibility Module has successfully started. 
12:39:09 L2 Microsoft-Windows-Windows Firewall With Advanced Security 2042 | Config Read Failed 
12:39:09 L3 Microsoft-Windows-DistributedCOM 10016 | The application-specific permission settings do not grant Local Activation permission for the COM Server application with CLSID  {6B3B8D23-FA8D-40B9-8DBD-B950333E2C52}
12:39:09 L3 Microsoft-Windows-DistributedCOM 10016 | The application-specific permission settings do not grant Local Activation permission for the COM Server application with CLSID  {6B3B8D23-FA8D-40B9-8DBD-B950333E2C52}
12:39:09 L2 Microsoft-Windows-Windows Firewall With Advanced Security 2042 | Config Read Failed 
12:39:09 L3 Microsoft-Windows-DNS-Client 1014 | Name resolution for the name wpad timed out after none of the configured DNS servers responded. Client PID 3936.
12:39:10 L4 TPM 18 | This event triggers the Trusted Platform Module (TPM) provisioning/status check to run.
12:39:10 L4 Microsoft-Windows-FilterManager 6 | File System Filter 'gameflt' (10.0, ?2102?-?03?-?14T12:35:58.000000000Z) has successfully loaded and registered with Filter Manager.
12:39:11 L4 Microsoft-Windows-HttpService 111 | Create URL group 0xFE00000220000001. Status 0x0. Process Id 0x2A58 Executable path \Device\HarddiskVolume3\Windows\System32\svchost.exe, User S-1-5-19
12:39:11 L4 Microsoft-Windows-HttpService 113 | Attempted to add URL (http://*:5357/985f2f2e-1fa9-40eb-8630-11dce1b52f08/) to URL group (0xFE00000220000001). Status: 0x0. Process Id 0x2A58 Executable path \Device\HarddiskVolume3\Windows\System32\svchost.exe, User S-1-
12:39:11 L4 Microsoft-Windows-Kernel-General 16 | The access history in hive \??\C:\Users\worki\AppData\Local\Packages\MicrosoftWindows.Client.CBS_cw5n1h2txyewy\Settings\settings.dat was cleared updating 16 keys and creating 8 modified pages.
12:39:11 L4 Microsoft-Windows-Kernel-General 16 | The access history in hive \??\C:\Users\worki\AppData\Local\Packages\Microsoft.Windows.StartMenuExperienceHost_cw5n1h2txyewy\Settings\settings.dat was cleared updating 17 keys and creating 2 modified pages.
12:39:12 L4 Service Control Manager 7040 | The start type of the IsolationSession service was changed from demand start to auto start.
12:39:14 L4 Microsoft-Windows-TPM-WMI 1282 | The TBS device identifier has been generated.
12:39:15 L4 Microsoft-Windows-Hyper-V-VmSwitch 292 | RSC offload modified for Port 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 (Friendly Name: FSE Switch) Previous: Disabled, Current: Enabled. Reason: Port create
12:39:15 L4 Microsoft-Windows-Hyper-V-VmSwitch 67 | Port 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 (Friendly Name: FSE Switch) successfully created on switch 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 (Friendly Name: FSE Switch).
12:39:15 L4 Microsoft-Windows-Hyper-V-VmSwitch 291 | RSC offload modified for NIC 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 (Friendly Name: FSE Switch) Previous IPv4: Disabled, Current IPv4: Disabled, Previous IPv6: Disabled, Current IPv6: Disabled. Reason: NIC create
12:39:15 L4 Microsoft-Windows-Hyper-V-VmSwitch 233 | The operation 'Create' succeeded on nic 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 (Friendly Name: FSE Switch), Instance Id {00000000-0000-0000-0000-000000000000}.
12:39:15 L4 Microsoft-Windows-Hyper-V-VmSwitch 232 | NIC 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 (Friendly Name: FSE Switch) successfully connected to port 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 (Friendly Name: FSE Switch) on switch 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0(Friendly
12:39:15 L4 Microsoft-Windows-Hyper-V-VmSwitch 9 | Switch 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 (Friendly Name: FSE Switch) successfully initialized.
12:39:15 L4 VfpExt 7036 | The  service entered the Filter attach start state.
12:39:15 L4 VfpExt 7036 | The  service entered the Filter attach complete state.
12:39:15 L4 VfpExt 7036 | The  service entered the Filter restart complete state.
12:39:15 L4 VfpExt 7036 | The  service entered the Filter restart start state.
12:39:15 L4 Microsoft-Windows-Hyper-V-VmSwitch 292 | RSC offload modified for Port 45710E6B-3DA3-44A5-82B9-3ADD6B58C33C (Friendly Name: Host Vnic 45710E6B-3DA3-44A5-82B9-3ADD6B58C33C) Previous: Disabled, Current: Enabled. Reason: Port create
12:39:15 L4 Microsoft-Windows-Hyper-V-VmSwitch 264 | Internal or External Port 45710E6B-3DA3-44A5-82B9-3ADD6B58C33C (Friendly Name: Host Vnic 45710E6B-3DA3-44A5-82B9-3ADD6B58C33C) successfully created on switch 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 (Friendly Name: FSE Switc
12:39:16 L4 Microsoft-Windows-Hyper-V-VmSwitch 291 | RSC offload modified for NIC 45710E6B-3DA3-44A5-82B9-3ADD6B58C33C (Friendly Name: FSE HostVnic) Previous IPv4: Disabled, Current IPv4: Disabled, Previous IPv6: Disabled, Current IPv6: Disabled. Reason: NIC create
12:39:16 L4 Microsoft-Windows-Hyper-V-VmSwitch 233 | The operation 'Create' succeeded on nic 45710E6B-3DA3-44A5-82B9-3ADD6B58C33C (Friendly Name: FSE HostVnic), Instance Id {00000000-0000-0000-0000-000000000000}.
12:39:16 L4 Microsoft-Windows-Hyper-V-VmSwitch 291 | RSC offload modified for NIC 45710E6B-3DA3-44A5-82B9-3ADD6B58C33C (Friendly Name: FSE HostVnic) Previous IPv4: Disabled, Current IPv4: Disabled, Previous IPv6: Disabled, Current IPv6: Disabled. Reason: NIC start
12:39:16 L4 Microsoft-Windows-Hyper-V-VmSwitch 7 | Miniport NIC 45710E6B-3DA3-44A5-82B9-3ADD6B58C33C (Friendly Name: FSE HostVnic) successfully initialized.
12:39:16 L4 Microsoft-Windows-Hyper-V-VmSwitch 232 | NIC 45710E6B-3DA3-44A5-82B9-3ADD6B58C33C (Friendly Name: FSE HostVnic) successfully connected to port 45710E6B-3DA3-44A5-82B9-3ADD6B58C33C (Friendly Name: Host Vnic 45710E6B-3DA3-44A5-82B9-3ADD6B58C33C) on switch 30BE601
12:39:16 L4 Microsoft-Windows-Hyper-V-VmSwitch 292 | RSC offload modified for Port 13C901F4-67ED-4354-AE47-728AEE00F06F (Friendly Name: 13C901F4-67ED-4354-AE47-728AEE00F06F) Previous: Disabled, Current: Enabled. Reason: Port create
12:39:16 L4 Microsoft-Windows-Hyper-V-VmSwitch 67 | Port 13C901F4-67ED-4354-AE47-728AEE00F06F (Friendly Name: 13C901F4-67ED-4354-AE47-728AEE00F06F) successfully created on switch 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 (Friendly Name: FSE Switch).
12:39:16 L4 Microsoft-Windows-Hyper-V-VmSwitch 291 | RSC offload modified for NIC 40437CB6-D3EB-4C44-B155-6ABE8EDD55C9--45710E6B-3DA3-44A5-82B9-3ADD6B58C33D (Friendly Name: ) Previous IPv4: Disabled, Current IPv4: Disabled, Previous IPv6: Disabled, Current IPv6: Disabled. 
12:39:16 L4 Microsoft-Windows-Hyper-V-VmSwitch 233 | The operation 'Create' succeeded on nic 40437CB6-D3EB-4C44-B155-6ABE8EDD55C9--45710E6B-3DA3-44A5-82B9-3ADD6B58C33D (Friendly Name: ), Instance Id {00000000-0000-0000-0000-000000000000}.
12:39:16 L4 Microsoft-Windows-Hyper-V-VmSwitch 232 | NIC 40437CB6-D3EB-4C44-B155-6ABE8EDD55C9--45710E6B-3DA3-44A5-82B9-3ADD6B58C33D (Friendly Name: ) successfully connected to port 13C901F4-67ED-4354-AE47-728AEE00F06F (Friendly Name: 13C901F4-67ED-4354-AE47-728AEE00F06F) o
12:39:16 L4 Microsoft-Windows-Hyper-V-VmSwitch 102 | Networking driver in 40437CB6-D3EB-4C44-B155-6ABE8EDD55C9 is loaded and the protocol version is negotiated to the most recent version (Virtual machine ID 40437CB6-D3EB-4C44-B155-6ABE8EDD55C9).
12:39:16 L4 Microsoft-Windows-Hyper-V-VmSwitch 291 | RSC offload modified for NIC 40437CB6-D3EB-4C44-B155-6ABE8EDD55C9--45710E6B-3DA3-44A5-82B9-3ADD6B58C33D (Friendly Name: ) Previous IPv4: Disabled, Current IPv4: Disabled, Previous IPv6: Disabled, Current IPv6: Disabled. 
12:39:16 L4 Microsoft-Windows-Hyper-V-VmSwitch 292 | RSC offload modified for Port 52677CC6-EB93-43E5-AFA3-8E6DDDF7BFB1 (Friendly Name: 52677CC6-EB93-43E5-AFA3-8E6DDDF7BFB1) Previous: Disabled, Current: Enabled. Reason: Port create
12:39:16 L4 Microsoft-Windows-Hyper-V-VmSwitch 67 | Port 52677CC6-EB93-43E5-AFA3-8E6DDDF7BFB1 (Friendly Name: 52677CC6-EB93-43E5-AFA3-8E6DDDF7BFB1) successfully created on switch 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 (Friendly Name: FSE Switch).
12:39:16 L4 Microsoft-Windows-Hyper-V-VmSwitch 291 | RSC offload modified for NIC 40437CB6-D3EB-4C44-B155-6ABE8EDD55C9--FC232FD7-4443-4791-A539-DEEF713EC4D4 (Friendly Name: ) Previous IPv4: Disabled, Current IPv4: Disabled, Previous IPv6: Disabled, Current IPv6: Disabled. 
12:39:16 L4 Microsoft-Windows-Hyper-V-VmSwitch 233 | The operation 'Create' succeeded on nic 40437CB6-D3EB-4C44-B155-6ABE8EDD55C9--FC232FD7-4443-4791-A539-DEEF713EC4D4 (Friendly Name: ), Instance Id {00000000-0000-0000-0000-000000000000}.
12:39:16 L4 Microsoft-Windows-Hyper-V-VmSwitch 232 | NIC 40437CB6-D3EB-4C44-B155-6ABE8EDD55C9--FC232FD7-4443-4791-A539-DEEF713EC4D4 (Friendly Name: ) successfully connected to port 52677CC6-EB93-43E5-AFA3-8E6DDDF7BFB1 (Friendly Name: 52677CC6-EB93-43E5-AFA3-8E6DDDF7BFB1) o
12:39:16 L4 Microsoft-Windows-Hyper-V-VmSwitch 102 | Networking driver in 40437CB6-D3EB-4C44-B155-6ABE8EDD55C9 is loaded and the protocol version is negotiated to the most recent version (Virtual machine ID 40437CB6-D3EB-4C44-B155-6ABE8EDD55C9).
12:39:16 L4 Microsoft-Windows-Hyper-V-VmSwitch 291 | RSC offload modified for NIC 40437CB6-D3EB-4C44-B155-6ABE8EDD55C9--FC232FD7-4443-4791-A539-DEEF713EC4D4 (Friendly Name: ) Previous IPv4: Disabled, Current IPv4: Disabled, Previous IPv6: Disabled, Current IPv6: Disabled. 
12:39:16 L4 Microsoft-Windows-TPM-WMI 1025 | The TPM was successfully provisioned and is now ready for use.
12:39:16 L4 Microsoft-Windows-Hyper-V-VmSwitch 292 | RSC offload modified for Port C2A74291-99A4-4E44-B760-0E683B110F74 (Friendly Name: C2A74291-99A4-4E44-B760-0E683B110F74) Previous: Disabled, Current: Enabled. Reason: Port create
12:39:16 L4 Microsoft-Windows-Hyper-V-VmSwitch 67 | Port C2A74291-99A4-4E44-B760-0E683B110F74 (Friendly Name: C2A74291-99A4-4E44-B760-0E683B110F74) successfully created on switch 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 (Friendly Name: FSE Switch).
12:39:16 L4 Microsoft-Windows-Hyper-V-VmSwitch 291 | RSC offload modified for NIC 40437CB6-D3EB-4C44-B155-6ABE8EDD55C9--4F991BA6-51EA-4FFC-9480-A11B16BAD236 (Friendly Name: ) Previous IPv4: Disabled, Current IPv4: Disabled, Previous IPv6: Disabled, Current IPv6: Disabled. 
12:39:16 L4 Microsoft-Windows-Hyper-V-VmSwitch 233 | The operation 'Create' succeeded on nic 40437CB6-D3EB-4C44-B155-6ABE8EDD55C9--4F991BA6-51EA-4FFC-9480-A11B16BAD236 (Friendly Name: ), Instance Id {00000000-0000-0000-0000-000000000000}.
12:39:16 L4 Microsoft-Windows-Hyper-V-VmSwitch 232 | NIC 40437CB6-D3EB-4C44-B155-6ABE8EDD55C9--4F991BA6-51EA-4FFC-9480-A11B16BAD236 (Friendly Name: ) successfully connected to port C2A74291-99A4-4E44-B760-0E683B110F74 (Friendly Name: C2A74291-99A4-4E44-B760-0E683B110F74) o
12:39:16 L4 Microsoft-Windows-Hyper-V-VmSwitch 102 | Networking driver in 40437CB6-D3EB-4C44-B155-6ABE8EDD55C9 is loaded and the protocol version is negotiated to the most recent version (Virtual machine ID 40437CB6-D3EB-4C44-B155-6ABE8EDD55C9).
12:39:42 L4 Service Control Manager 7040 | The start type of the IsolationSession service was changed from auto start to demand start.
12:40:00 L3 Microsoft-Windows-DistributedCOM 10016 | The application-specific permission settings do not grant Local Activation permission for the COM Server application with CLSID  {2593F8B9-4EAF-457C-B68A-50F6B8EA6B54}
12:41:06 L4 Microsoft-Windows-HttpService 111 | Create URL group 0xFE00000020000001. Status 0x0. Process Id 0x1114 Executable path \Device\HarddiskVolume3\Windows\System32\spoolsv.exe, User S-1-5-18
12:41:06 L4 Microsoft-Windows-HttpService 113 | Attempted to add URL (http://*:5357/865735e6-f580-4b32-98e5-5e3ac409ab87/) to URL group (0xFE00000020000001). Status: 0x0. Process Id 0x1114 Executable path \Device\HarddiskVolume3\Windows\System32\spoolsv.exe, User S-1-
12:41:09 L3 Microsoft-Windows-DistributedCOM 10016 | The application-specific permission settings do not grant Local Activation permission for the COM Server application with CLSID  {9EA82395-E31B-41CA-8DF7-EC1CEE7194DF}
12:41:09 L2 Service Control Manager 7023 | The Downloaded Maps Manager service terminated with the following error:  The request is not supported.
12:41:10 L4 Microsoft-Windows-Time-Service 158 | The time provider 'VMICTimeProvider' has indicated that the current hardware and operating environment is not supported and has stopped. This behavior is expected for VMICTimeProvider on non-HyperV-guest environments. Th
12:41:10 L4 Microsoft-Windows-Time-Service 37 | The time provider NtpClient is currently receiving valid time data from time.windows.com,0x9 (ntp.m|0x9|0.0.0.0:123->168.61.215.74:123).
12:41:10 L3 Microsoft-Windows-DistributedCOM 10016 | The application-specific permission settings do not grant Local Launch permission for the COM Server application with CLSID  Windows.SecurityCenter.WscDataProtection
12:43:24 L3 e1rexpress 27 | Intel(R) I211 Gigabit Network Connection  Network link is disconnected.
12:43:45 L4 Microsoft-Windows-HttpService 114 | Removed URL (http://*:5357/865735e6-f580-4b32-98e5-5e3ac409ab87/) from URL group (0xFE00000020000001). Process Id 0x1114 Executable path \Device\HarddiskVolume3\Windows\System32\spoolsv.exe, User S-1-5-18
12:43:45 L4 Microsoft-Windows-HttpService 117 | Delete URL group 0xFE00000020000001. Status 0x0. Process Id 0x1114 Executable path \Device\HarddiskVolume3\Windows\System32\spoolsv.exe, User S-1-5-18
12:44:10 L4 Microsoft-Windows-TPM-WMI 1808 | This device has updated Secure Boot CA/keys. This device signature information is included here. DeviceAttributes: BaseBoardManufacturer:ASRock;FirmwareManufacturer:American Megatrends Inc.;FirmwareVersion:P1.40;OEMMode
=== Application
12:23:15 L4 SecurityCenter 15 | Updated Windows Defender status successfully to SECURITY_PRODUCT_STATE_ON.
12:39:06 L4 Microsoft-Windows-User Profiles Service 1531 | The User Profile Service has started successfully.   
12:39:06 L4 Microsoft-Windows-WMI 5615 | Windows Management Instrumentation Service started sucessfully
12:39:07 L4 Microsoft-Windows-WMI 5617 | Windows Management Instrumentation Service subsystems initialized successfully
12:39:08 L4 Microsoft-Windows-Winlogon 6003 | The winlogon notification subscriber <SessionEnv> was unavailable to handle a critical notification event.
12:39:09 L4 Microsoft-Windows-Winlogon 6000 | The winlogon notification subscriber <SessionEnv> was unavailable to handle a notification event.
12:39:14 L4 Windows Error Reporting 1001 | Fault bucket , type 0 Event Name: LiveKernelEvent
12:39:14 L4 Microsoft-Windows-Search 1003 | The Windows Search Service started. 
12:39:15 L4 Windows Error Reporting 1001 | Fault bucket , type 0 Event Name: LiveKernelEvent
12:40:35 L4 Chrome 256 | [20132:19032:1219/124035.265:INFO:chrome\browser\extensions\extension_garbage_collector.cc:212] Garbage collection for extensions on file thread is complete.
12:41:09 L4 edgeupdate 0 | Service stopped.
12:41:10 L4 Microsoft-Windows-Security-SPP 900 | The Software Protection service is starting. Parameters:<explicit>
12:41:10 L4 Microsoft-Windows-Security-SPP 16394 | Offline downlevel migration succeeded.
12:41:10 L4 Microsoft-Windows-Security-SPP 1066 | Initialization status for service objects. C:\WINDOWS\system32\sppwinob.dll, msft:spp/windowsfunctionality/agent/7.0, 0x00000000, 0x00000000
12:41:10 L4 Microsoft-Windows-Security-SPP 1003 | The Software Protection service has completed licensing status check. Application Id=55c92734-d682-4d71-983e-d6ec3f16059f
12:41:10 L0 Microsoft-Windows-Security-SPP 902 | The Software Protection service has started. 10.0.26100.10248
12:41:10 L4 SecurityCenter 1 | The Windows Security Center Service has started.
12:41:14 L4 SecurityCenter 15 | Updated Windows Defender status successfully to SECURITY_PRODUCT_STATE_ON.
12:41:16 L4 SecurityCenter 15 | Updated Windows Defender status successfully to SECURITY_PRODUCT_STATE_ON.
12:41:40 L4 Microsoft-Windows-Security-SPP 16384 | Successfully scheduled Software Protection service for re-start at 2126-11-25T18:41:40Z. Reason: RulesEngine.
12:41:40 L0 Microsoft-Windows-Security-SPP 903 | The Software Protection service has stopped. 
12:42:06 L4 Windows Error Reporting 1001 | Fault bucket , type 0 Event Name: LiveKernelEvent
12:42:06 L4 Windows Error Reporting 1001 | Fault bucket , type 0 Event Name: LiveKernelEvent
```
