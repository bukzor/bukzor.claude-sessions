---
captured: "2026-12-07"
method: ./2026-12-07-000-windows-system-log-20-00-21-10-cst-level-3-plus-wsl-hyper-v-kernel-power.sh
---

# Windows System log 20:00-21:10 CST, level<=3 plus WSL/Hyper-V/Kernel-Power

```sh
'powershell' '-Command' 'Get-WinEvent -FilterHashtable @{LogName="System"; StartTime=[datetime]"2026-12-07T20:00:00"; EndTime=[datetime]"2026-12-07T21:10:00"} | Select-Object TimeCreated,Id,LevelDisplayName,ProviderName,Message | Format-List'
```

```


TimeCreated      : 12/7/2026 9:06:32 PM
Id               : 1
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-IsolatedUserMode
Message          : Secure Trustlet \??\C:\WINDOWS\System32\NgcIso.exe Id 6 and Pid 17128 started with status 
                   STATUS_SUCCESS.

TimeCreated      : 12/7/2026 9:06:32 PM
Id               : 5
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-IsolatedUserMode
Message          : Secure Trustlet NULL Id 0 and Pid 0 started with status STATUS_SUCCESS.

TimeCreated      : 12/7/2026 9:01:52 PM
Id               : 158
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Time-Service
Message          : The time provider 'VMICTimeProvider' has indicated that the current hardware and operating 
                   environment is not supported and has stopped. This behavior is expected for VMICTimeProvider on 
                   non-HyperV-guest environments. This may be the expected behavior for the current provider in the 
                   current operating environment as well.

TimeCreated      : 12/7/2026 8:59:04 PM
Id               : 291
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : RSC offload modified for NIC 
                   8429C703-BE0F-408B-8D64-690C402DC70E--4F991BA6-51EA-4FFC-9480-A11B16BAD236 (Friendly Name: ) 
                   Previous IPv4: Disabled, Current IPv4: Enabled, Previous IPv6: Disabled, Current IPv6: Enabled. 
                   Reason: RSC OID

TimeCreated      : 12/7/2026 8:59:04 PM
Id               : 102
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : Networking driver in 8429C703-BE0F-408B-8D64-690C402DC70E is loaded and the protocol version is 
                   negotiated to the most recent version (Virtual machine ID 8429C703-BE0F-408B-8D64-690C402DC70E).

TimeCreated      : 12/7/2026 8:59:04 PM
Id               : 232
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : NIC 8429C703-BE0F-408B-8D64-690C402DC70E--4F991BA6-51EA-4FFC-9480-A11B16BAD236 (Friendly Name: ) 
                   successfully connected to port 7ECE068C-207F-4472-99B5-F1BF479632F3 (Friendly Name: 
                   7ECE068C-207F-4472-99B5-F1BF479632F3) on switch 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0(Friendly Name: 
                   FSE Switch).

TimeCreated      : 12/7/2026 8:59:04 PM
Id               : 233
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : The operation 'Create' succeeded on nic 
                   8429C703-BE0F-408B-8D64-690C402DC70E--4F991BA6-51EA-4FFC-9480-A11B16BAD236 (Friendly Name: ), 
                   Instance Id {00000000-0000-0000-0000-000000000000}.

TimeCreated      : 12/7/2026 8:59:04 PM
Id               : 291
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : RSC offload modified for NIC 
                   8429C703-BE0F-408B-8D64-690C402DC70E--4F991BA6-51EA-4FFC-9480-A11B16BAD236 (Friendly Name: ) 
                   Previous IPv4: Disabled, Current IPv4: Disabled, Previous IPv6: Disabled, Current IPv6: Disabled. 
                   Reason: NIC create

TimeCreated      : 12/7/2026 8:59:04 PM
Id               : 67
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : Port 7ECE068C-207F-4472-99B5-F1BF479632F3 (Friendly Name: 7ECE068C-207F-4472-99B5-F1BF479632F3) 
                   successfully created on switch 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 (Friendly Name: FSE Switch).

TimeCreated      : 12/7/2026 8:59:04 PM
Id               : 292
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : RSC offload modified for Port 7ECE068C-207F-4472-99B5-F1BF479632F3 (Friendly Name: 
                   7ECE068C-207F-4472-99B5-F1BF479632F3) Previous: Disabled, Current: Enabled. Reason: Port create

TimeCreated      : 12/7/2026 8:59:04 PM
Id               : 291
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : RSC offload modified for NIC 
                   8429C703-BE0F-408B-8D64-690C402DC70E--FC232FD7-4443-4791-A539-DEEF713EC4D4 (Friendly Name: ) 
                   Previous IPv4: Disabled, Current IPv4: Enabled, Previous IPv6: Disabled, Current IPv6: Enabled. 
                   Reason: RSC OID

TimeCreated      : 12/7/2026 8:59:04 PM
Id               : 291
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : RSC offload modified for NIC 
                   8429C703-BE0F-408B-8D64-690C402DC70E--FC232FD7-4443-4791-A539-DEEF713EC4D4 (Friendly Name: ) 
                   Previous IPv4: Disabled, Current IPv4: Disabled, Previous IPv6: Disabled, Current IPv6: Disabled. 
                   Reason: NIC connect

TimeCreated      : 12/7/2026 8:59:04 PM
Id               : 102
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : Networking driver in 8429C703-BE0F-408B-8D64-690C402DC70E is loaded and the protocol version is 
                   negotiated to the most recent version (Virtual machine ID 8429C703-BE0F-408B-8D64-690C402DC70E).

TimeCreated      : 12/7/2026 8:59:04 PM
Id               : 232
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : NIC 8429C703-BE0F-408B-8D64-690C402DC70E--FC232FD7-4443-4791-A539-DEEF713EC4D4 (Friendly Name: ) 
                   successfully connected to port A6D2ED7D-09C5-4C4F-B453-F33484375393 (Friendly Name: 
                   A6D2ED7D-09C5-4C4F-B453-F33484375393) on switch 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0(Friendly Name: 
                   FSE Switch).

TimeCreated      : 12/7/2026 8:59:04 PM
Id               : 233
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : The operation 'Create' succeeded on nic 
                   8429C703-BE0F-408B-8D64-690C402DC70E--FC232FD7-4443-4791-A539-DEEF713EC4D4 (Friendly Name: ), 
                   Instance Id {00000000-0000-0000-0000-000000000000}.

TimeCreated      : 12/7/2026 8:59:04 PM
Id               : 291
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : RSC offload modified for NIC 
                   8429C703-BE0F-408B-8D64-690C402DC70E--FC232FD7-4443-4791-A539-DEEF713EC4D4 (Friendly Name: ) 
                   Previous IPv4: Disabled, Current IPv4: Disabled, Previous IPv6: Disabled, Current IPv6: Disabled. 
                   Reason: NIC create

TimeCreated      : 12/7/2026 8:59:04 PM
Id               : 67
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : Port A6D2ED7D-09C5-4C4F-B453-F33484375393 (Friendly Name: A6D2ED7D-09C5-4C4F-B453-F33484375393) 
                   successfully created on switch 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 (Friendly Name: FSE Switch).

TimeCreated      : 12/7/2026 8:59:04 PM
Id               : 292
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : RSC offload modified for Port A6D2ED7D-09C5-4C4F-B453-F33484375393 (Friendly Name: 
                   A6D2ED7D-09C5-4C4F-B453-F33484375393) Previous: Disabled, Current: Enabled. Reason: Port create

TimeCreated      : 12/7/2026 8:59:04 PM
Id               : 291
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : RSC offload modified for NIC 
                   8429C703-BE0F-408B-8D64-690C402DC70E--45710E6B-3DA3-44A5-82B9-3ADD6B58C33D (Friendly Name: ) 
                   Previous IPv4: Disabled, Current IPv4: Enabled, Previous IPv6: Disabled, Current IPv6: Enabled. 
                   Reason: RSC OID

TimeCreated      : 12/7/2026 8:59:04 PM
Id               : 291
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : RSC offload modified for NIC 
                   8429C703-BE0F-408B-8D64-690C402DC70E--45710E6B-3DA3-44A5-82B9-3ADD6B58C33D (Friendly Name: ) 
                   Previous IPv4: Disabled, Current IPv4: Disabled, Previous IPv6: Disabled, Current IPv6: Disabled. 
                   Reason: NIC connect

TimeCreated      : 12/7/2026 8:59:04 PM
Id               : 102
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : Networking driver in 8429C703-BE0F-408B-8D64-690C402DC70E is loaded and the protocol version is 
                   negotiated to the most recent version (Virtual machine ID 8429C703-BE0F-408B-8D64-690C402DC70E).

TimeCreated      : 12/7/2026 8:59:04 PM
Id               : 232
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : NIC 8429C703-BE0F-408B-8D64-690C402DC70E--45710E6B-3DA3-44A5-82B9-3ADD6B58C33D (Friendly Name: ) 
                   successfully connected to port F296CCF5-2B65-4F37-BBD6-74426426AC8B (Friendly Name: 
                   F296CCF5-2B65-4F37-BBD6-74426426AC8B) on switch 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0(Friendly Name: 
                   FSE Switch).

TimeCreated      : 12/7/2026 8:59:04 PM
Id               : 233
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : The operation 'Create' succeeded on nic 
                   8429C703-BE0F-408B-8D64-690C402DC70E--45710E6B-3DA3-44A5-82B9-3ADD6B58C33D (Friendly Name: ), 
                   Instance Id {00000000-0000-0000-0000-000000000000}.

TimeCreated      : 12/7/2026 8:59:04 PM
Id               : 291
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : RSC offload modified for NIC 
                   8429C703-BE0F-408B-8D64-690C402DC70E--45710E6B-3DA3-44A5-82B9-3ADD6B58C33D (Friendly Name: ) 
                   Previous IPv4: Disabled, Current IPv4: Disabled, Previous IPv6: Disabled, Current IPv6: Disabled. 
                   Reason: NIC create

TimeCreated      : 12/7/2026 8:59:04 PM
Id               : 67
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : Port F296CCF5-2B65-4F37-BBD6-74426426AC8B (Friendly Name: F296CCF5-2B65-4F37-BBD6-74426426AC8B) 
                   successfully created on switch 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 (Friendly Name: FSE Switch).

TimeCreated      : 12/7/2026 8:59:04 PM
Id               : 292
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : RSC offload modified for Port F296CCF5-2B65-4F37-BBD6-74426426AC8B (Friendly Name: 
                   F296CCF5-2B65-4F37-BBD6-74426426AC8B) Previous: Disabled, Current: Enabled. Reason: Port create

TimeCreated      : 12/7/2026 8:52:53 PM
Id               : 19
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-WindowsUpdateClient
Message          : Installation Successful: Windows successfully installed the following update: Security Intelligence 
                   Update for Microsoft Defender Antivirus - KB2267602 (Version 1.463.657.0) - Current Channel (Broad)

TimeCreated      : 12/7/2026 8:52:42 PM
Id               : 43
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-WindowsUpdateClient
Message          : Installation Started: Windows has started installing the following update: Security Intelligence 
                   Update for Microsoft Defender Antivirus - KB2267602 (Version 1.463.657.0) - Current Channel (Broad)

TimeCreated      : 12/7/2026 8:52:42 PM
Id               : 44
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-WindowsUpdateClient
Message          : Windows Update started downloading an update.

TimeCreated      : 12/7/2026 8:51:28 PM
Id               : 2
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-IsolatedUserMode
Message          : Secure Trustlet Id 6 and Pid 6920 stopped with status STATUS_SUCCESS.

TimeCreated      : 12/7/2026 8:48:55 PM
Id               : 71
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : Delete complete for port 53F352B0-9106-4E08-AE2A-C3A6093D8C4D (Friendly Name: 
                   53F352B0-9106-4E08-AE2A-C3A6093D8C4D).

TimeCreated      : 12/7/2026 8:48:55 PM
Id               : 69
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : Port 53F352B0-9106-4E08-AE2A-C3A6093D8C4D (Friendly Name: 53F352B0-9106-4E08-AE2A-C3A6093D8C4D) 
                   successfully deleted - switch 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 (Friendly Name: FSE Switch).

TimeCreated      : 12/7/2026 8:48:55 PM
Id               : 233
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : The operation 'Delete' succeeded on nic 
                   A6B35FFF-DD0B-4F22-9627-51FC11BF590E--45710E6B-3DA3-44A5-82B9-3ADD6B58C33D (Friendly Name: ), 
                   Instance Id {00000000-0000-0000-0000-000000000000}.

TimeCreated      : 12/7/2026 8:48:55 PM
Id               : 234
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : NIC A6B35FFF-DD0B-4F22-9627-51FC11BF590E--45710E6B-3DA3-44A5-82B9-3ADD6B58C33D successfully 
                   disconnected from port .

TimeCreated      : 12/7/2026 8:48:55 PM
Id               : 71
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : Delete complete for port 0E96E659-22A7-4BB1-8DF1-5575EE8A22B5 (Friendly Name: 
                   0E96E659-22A7-4BB1-8DF1-5575EE8A22B5).

TimeCreated      : 12/7/2026 8:48:55 PM
Id               : 69
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : Port 0E96E659-22A7-4BB1-8DF1-5575EE8A22B5 (Friendly Name: 0E96E659-22A7-4BB1-8DF1-5575EE8A22B5) 
                   successfully deleted - switch 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 (Friendly Name: FSE Switch).

TimeCreated      : 12/7/2026 8:48:55 PM
Id               : 233
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : The operation 'Delete' succeeded on nic 
                   A6B35FFF-DD0B-4F22-9627-51FC11BF590E--FC232FD7-4443-4791-A539-DEEF713EC4D4 (Friendly Name: ), 
                   Instance Id {00000000-0000-0000-0000-000000000000}.

TimeCreated      : 12/7/2026 8:48:55 PM
Id               : 234
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : NIC A6B35FFF-DD0B-4F22-9627-51FC11BF590E--FC232FD7-4443-4791-A539-DEEF713EC4D4 successfully 
                   disconnected from port .

TimeCreated      : 12/7/2026 8:48:55 PM
Id               : 71
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : Delete complete for port 54D59919-E408-4C04-89AB-7A2238144CCF (Friendly Name: 
                   54D59919-E408-4C04-89AB-7A2238144CCF).

TimeCreated      : 12/7/2026 8:48:55 PM
Id               : 69
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : Port 54D59919-E408-4C04-89AB-7A2238144CCF (Friendly Name: 54D59919-E408-4C04-89AB-7A2238144CCF) 
                   successfully deleted - switch 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 (Friendly Name: FSE Switch).

TimeCreated      : 12/7/2026 8:48:55 PM
Id               : 233
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : The operation 'Delete' succeeded on nic 
                   A6B35FFF-DD0B-4F22-9627-51FC11BF590E--4F991BA6-51EA-4FFC-9480-A11B16BAD236 (Friendly Name: ), 
                   Instance Id {00000000-0000-0000-0000-000000000000}.

TimeCreated      : 12/7/2026 8:48:55 PM
Id               : 234
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : NIC A6B35FFF-DD0B-4F22-9627-51FC11BF590E--4F991BA6-51EA-4FFC-9480-A11B16BAD236 successfully 
                   disconnected from port .

TimeCreated      : 12/7/2026 8:48:55 PM
Id               : 234
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : NIC A6B35FFF-DD0B-4F22-9627-51FC11BF590E--FC232FD7-4443-4791-A539-DEEF713EC4D4 successfully 
                   disconnected from port .

TimeCreated      : 12/7/2026 8:48:55 PM
Id               : 234
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : NIC A6B35FFF-DD0B-4F22-9627-51FC11BF590E--45710E6B-3DA3-44A5-82B9-3ADD6B58C33D successfully 
                   disconnected from port .

TimeCreated      : 12/7/2026 8:47:39 PM
Id               : 291
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : RSC offload modified for NIC 
                   A6B35FFF-DD0B-4F22-9627-51FC11BF590E--4F991BA6-51EA-4FFC-9480-A11B16BAD236 (Friendly Name: ) 
                   Previous IPv4: Disabled, Current IPv4: Enabled, Previous IPv6: Disabled, Current IPv6: Enabled. 
                   Reason: RSC OID

TimeCreated      : 12/7/2026 8:47:39 PM
Id               : 102
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : Networking driver in A6B35FFF-DD0B-4F22-9627-51FC11BF590E is loaded and the protocol version is 
                   negotiated to the most recent version (Virtual machine ID A6B35FFF-DD0B-4F22-9627-51FC11BF590E).

TimeCreated      : 12/7/2026 8:47:39 PM
Id               : 232
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : NIC A6B35FFF-DD0B-4F22-9627-51FC11BF590E--4F991BA6-51EA-4FFC-9480-A11B16BAD236 (Friendly Name: ) 
                   successfully connected to port 54D59919-E408-4C04-89AB-7A2238144CCF (Friendly Name: 
                   54D59919-E408-4C04-89AB-7A2238144CCF) on switch 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0(Friendly Name: 
                   FSE Switch).

TimeCreated      : 12/7/2026 8:47:39 PM
Id               : 233
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : The operation 'Create' succeeded on nic 
                   A6B35FFF-DD0B-4F22-9627-51FC11BF590E--4F991BA6-51EA-4FFC-9480-A11B16BAD236 (Friendly Name: ), 
                   Instance Id {00000000-0000-0000-0000-000000000000}.

TimeCreated      : 12/7/2026 8:47:39 PM
Id               : 291
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : RSC offload modified for NIC 
                   A6B35FFF-DD0B-4F22-9627-51FC11BF590E--4F991BA6-51EA-4FFC-9480-A11B16BAD236 (Friendly Name: ) 
                   Previous IPv4: Disabled, Current IPv4: Disabled, Previous IPv6: Disabled, Current IPv6: Disabled. 
                   Reason: NIC create

TimeCreated      : 12/7/2026 8:47:39 PM
Id               : 67
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : Port 54D59919-E408-4C04-89AB-7A2238144CCF (Friendly Name: 54D59919-E408-4C04-89AB-7A2238144CCF) 
                   successfully created on switch 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 (Friendly Name: FSE Switch).

TimeCreated      : 12/7/2026 8:47:39 PM
Id               : 292
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : RSC offload modified for Port 54D59919-E408-4C04-89AB-7A2238144CCF (Friendly Name: 
                   54D59919-E408-4C04-89AB-7A2238144CCF) Previous: Disabled, Current: Enabled. Reason: Port create

TimeCreated      : 12/7/2026 8:47:39 PM
Id               : 291
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : RSC offload modified for NIC 
                   A6B35FFF-DD0B-4F22-9627-51FC11BF590E--FC232FD7-4443-4791-A539-DEEF713EC4D4 (Friendly Name: ) 
                   Previous IPv4: Disabled, Current IPv4: Enabled, Previous IPv6: Disabled, Current IPv6: Enabled. 
                   Reason: RSC OID

TimeCreated      : 12/7/2026 8:47:39 PM
Id               : 291
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : RSC offload modified for NIC 
                   A6B35FFF-DD0B-4F22-9627-51FC11BF590E--FC232FD7-4443-4791-A539-DEEF713EC4D4 (Friendly Name: ) 
                   Previous IPv4: Disabled, Current IPv4: Disabled, Previous IPv6: Disabled, Current IPv6: Disabled. 
                   Reason: NIC connect

TimeCreated      : 12/7/2026 8:47:39 PM
Id               : 102
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : Networking driver in A6B35FFF-DD0B-4F22-9627-51FC11BF590E is loaded and the protocol version is 
                   negotiated to the most recent version (Virtual machine ID A6B35FFF-DD0B-4F22-9627-51FC11BF590E).

TimeCreated      : 12/7/2026 8:47:39 PM
Id               : 232
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : NIC A6B35FFF-DD0B-4F22-9627-51FC11BF590E--FC232FD7-4443-4791-A539-DEEF713EC4D4 (Friendly Name: ) 
                   successfully connected to port 0E96E659-22A7-4BB1-8DF1-5575EE8A22B5 (Friendly Name: 
                   0E96E659-22A7-4BB1-8DF1-5575EE8A22B5) on switch 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0(Friendly Name: 
                   FSE Switch).

TimeCreated      : 12/7/2026 8:47:39 PM
Id               : 233
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : The operation 'Create' succeeded on nic 
                   A6B35FFF-DD0B-4F22-9627-51FC11BF590E--FC232FD7-4443-4791-A539-DEEF713EC4D4 (Friendly Name: ), 
                   Instance Id {00000000-0000-0000-0000-000000000000}.

TimeCreated      : 12/7/2026 8:47:39 PM
Id               : 291
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : RSC offload modified for NIC 
                   A6B35FFF-DD0B-4F22-9627-51FC11BF590E--FC232FD7-4443-4791-A539-DEEF713EC4D4 (Friendly Name: ) 
                   Previous IPv4: Disabled, Current IPv4: Disabled, Previous IPv6: Disabled, Current IPv6: Disabled. 
                   Reason: NIC create

TimeCreated      : 12/7/2026 8:47:38 PM
Id               : 67
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : Port 0E96E659-22A7-4BB1-8DF1-5575EE8A22B5 (Friendly Name: 0E96E659-22A7-4BB1-8DF1-5575EE8A22B5) 
                   successfully created on switch 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 (Friendly Name: FSE Switch).

TimeCreated      : 12/7/2026 8:47:38 PM
Id               : 292
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : RSC offload modified for Port 0E96E659-22A7-4BB1-8DF1-5575EE8A22B5 (Friendly Name: 
                   0E96E659-22A7-4BB1-8DF1-5575EE8A22B5) Previous: Disabled, Current: Enabled. Reason: Port create

TimeCreated      : 12/7/2026 8:47:38 PM
Id               : 291
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : RSC offload modified for NIC 
                   A6B35FFF-DD0B-4F22-9627-51FC11BF590E--45710E6B-3DA3-44A5-82B9-3ADD6B58C33D (Friendly Name: ) 
                   Previous IPv4: Enabled, Current IPv4: Enabled, Previous IPv6: Enabled, Current IPv6: Enabled. 
                   Reason: NIC connect

TimeCreated      : 12/7/2026 8:47:38 PM
Id               : 291
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : RSC offload modified for NIC 
                   A6B35FFF-DD0B-4F22-9627-51FC11BF590E--45710E6B-3DA3-44A5-82B9-3ADD6B58C33D (Friendly Name: ) 
                   Previous IPv4: Enabled, Current IPv4: Enabled, Previous IPv6: Enabled, Current IPv6: Enabled. 
                   Reason: NIC connect

TimeCreated      : 12/7/2026 8:47:38 PM
Id               : 291
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : RSC offload modified for NIC 
                   A6B35FFF-DD0B-4F22-9627-51FC11BF590E--45710E6B-3DA3-44A5-82B9-3ADD6B58C33D (Friendly Name: ) 
                   Previous IPv4: Disabled, Current IPv4: Enabled, Previous IPv6: Disabled, Current IPv6: Enabled. 
                   Reason: RSC OID

TimeCreated      : 12/7/2026 8:47:38 PM
Id               : 291
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : RSC offload modified for NIC 
                   A6B35FFF-DD0B-4F22-9627-51FC11BF590E--45710E6B-3DA3-44A5-82B9-3ADD6B58C33D (Friendly Name: ) 
                   Previous IPv4: Disabled, Current IPv4: Disabled, Previous IPv6: Disabled, Current IPv6: Disabled. 
                   Reason: NIC connect

TimeCreated      : 12/7/2026 8:47:38 PM
Id               : 102
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : Networking driver in A6B35FFF-DD0B-4F22-9627-51FC11BF590E is loaded and the protocol version is 
                   negotiated to the most recent version (Virtual machine ID A6B35FFF-DD0B-4F22-9627-51FC11BF590E).

TimeCreated      : 12/7/2026 8:47:38 PM
Id               : 232
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : NIC A6B35FFF-DD0B-4F22-9627-51FC11BF590E--45710E6B-3DA3-44A5-82B9-3ADD6B58C33D (Friendly Name: ) 
                   successfully connected to port 53F352B0-9106-4E08-AE2A-C3A6093D8C4D (Friendly Name: 
                   53F352B0-9106-4E08-AE2A-C3A6093D8C4D) on switch 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0(Friendly Name: 
                   FSE Switch).

TimeCreated      : 12/7/2026 8:47:38 PM
Id               : 233
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : The operation 'Create' succeeded on nic 
                   A6B35FFF-DD0B-4F22-9627-51FC11BF590E--45710E6B-3DA3-44A5-82B9-3ADD6B58C33D (Friendly Name: ), 
                   Instance Id {00000000-0000-0000-0000-000000000000}.

TimeCreated      : 12/7/2026 8:47:38 PM
Id               : 291
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : RSC offload modified for NIC 
                   A6B35FFF-DD0B-4F22-9627-51FC11BF590E--45710E6B-3DA3-44A5-82B9-3ADD6B58C33D (Friendly Name: ) 
                   Previous IPv4: Disabled, Current IPv4: Disabled, Previous IPv6: Disabled, Current IPv6: Disabled. 
                   Reason: NIC create

TimeCreated      : 12/7/2026 8:47:38 PM
Id               : 67
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : Port 53F352B0-9106-4E08-AE2A-C3A6093D8C4D (Friendly Name: 53F352B0-9106-4E08-AE2A-C3A6093D8C4D) 
                   successfully created on switch 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 (Friendly Name: FSE Switch).

TimeCreated      : 12/7/2026 8:47:38 PM
Id               : 292
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : RSC offload modified for Port 53F352B0-9106-4E08-AE2A-C3A6093D8C4D (Friendly Name: 
                   53F352B0-9106-4E08-AE2A-C3A6093D8C4D) Previous: Disabled, Current: Enabled. Reason: Port create

TimeCreated      : 12/7/2026 8:47:30 PM
Id               : 1808
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-TPM-WMI
Message          : This device has updated Secure Boot CA/keys. This device signature information is included here.
                   DeviceAttributes: BaseBoardManufacturer:ASRock;FirmwareManufacturer:American Megatrends 
                   Inc.;FirmwareVersion:P1.40;OEMModelNumber:To Be Filled By O.E.M.;OEMModelBaseBoard:B550AM 
                   Gaming;OEMModelSystemFamily:To Be Filled By O.E.M.;OEMManufacturerName:To Be Filled By 
                   O.E.M.;OEMModelSKU:To Be Filled By O.E.M.;OSArchitecture:amd64;
                   BucketId: b3fda3ee0aba668f103728e5fcc2a52f014d1bab78281ec58a22cdde520718e2
                   BucketConfidenceLevel: High Confidence
                   UpdateType: Windows UEFI CA 2023 (DB), Option ROM CA 2023 (DB), 3P UEFI CA 2023 (DB), KEK 2023, 
                   Boot Manager (2023)
                   For more information, please see https://go.microsoft.com/fwlink/?linkid=2301018.

TimeCreated      : 12/7/2026 8:44:33 PM
Id               : 10016
LevelDisplayName : Warning
ProviderName     : Microsoft-Windows-DistributedCOM
Message          : The application-specific permission settings do not grant Local Launch permission for the COM 
                   Server application with CLSID 
                   Windows.SecurityCenter.WscDataProtection
                    and APPID 
                   Unavailable
                    to the user NT AUTHORITY\SYSTEM SID (S-1-5-18) from address LocalHost (Using LRPC) running in the 
                   application container Unavailable SID (Unavailable). This security permission can be modified using 
                   the Component Services administrative tool.

TimeCreated      : 12/7/2026 8:44:32 PM
Id               : 37
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Time-Service
Message          : The time provider NtpClient is currently receiving valid time data from time.windows.com,0x9 
                   (ntp.m|0x9|0.0.0.0:123->168.61.215.74:123).

TimeCreated      : 12/7/2026 8:44:32 PM
Id               : 158
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Time-Service
Message          : The time provider 'VMICTimeProvider' has indicated that the current hardware and operating 
                   environment is not supported and has stopped. This behavior is expected for VMICTimeProvider on 
                   non-HyperV-guest environments. This may be the expected behavior for the current provider in the 
                   current operating environment as well.

TimeCreated      : 12/7/2026 8:44:32 PM
Id               : 7023
LevelDisplayName : Error
ProviderName     : Service Control Manager
Message          : The Downloaded Maps Manager service terminated with the following error: 
                   The request is not supported.

TimeCreated      : 12/7/2026 8:44:31 PM
Id               : 10016
LevelDisplayName : Warning
ProviderName     : Microsoft-Windows-DistributedCOM
Message          : The application-specific permission settings do not grant Local Activation permission for the COM 
                   Server application with CLSID 
                   {9EA82395-E31B-41CA-8DF7-EC1CEE7194DF}
                    and APPID 
                   {2ED83BAA-B2FD-43B1-99BF-E6149C622692}
                    to the user NT AUTHORITY\NETWORK SERVICE SID (S-1-5-20) from address LocalHost (Using LRPC) 
                   running in the application container Unavailable SID (Unavailable). This security permission can be 
                   modified using the Component Services administrative tool.

TimeCreated      : 12/7/2026 8:44:09 PM
Id               : 71
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : Delete complete for port 6C9AAC9E-3296-4441-856F-856344AA8C42 (Friendly Name: 
                   6C9AAC9E-3296-4441-856F-856344AA8C42).

TimeCreated      : 12/7/2026 8:44:09 PM
Id               : 69
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : Port 6C9AAC9E-3296-4441-856F-856344AA8C42 (Friendly Name: 6C9AAC9E-3296-4441-856F-856344AA8C42) 
                   successfully deleted - switch 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 (Friendly Name: FSE Switch).

TimeCreated      : 12/7/2026 8:44:09 PM
Id               : 233
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : The operation 'Delete' succeeded on nic 
                   3FB6F6B1-1F3B-4FEE-B6AC-983404DA8B5D--45710E6B-3DA3-44A5-82B9-3ADD6B58C33D (Friendly Name: ), 
                   Instance Id {00000000-0000-0000-0000-000000000000}.

TimeCreated      : 12/7/2026 8:44:09 PM
Id               : 234
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : NIC 3FB6F6B1-1F3B-4FEE-B6AC-983404DA8B5D--45710E6B-3DA3-44A5-82B9-3ADD6B58C33D successfully 
                   disconnected from port .

TimeCreated      : 12/7/2026 8:44:09 PM
Id               : 71
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : Delete complete for port 942B69D4-C2A9-4867-9824-F30032DA6EC8 (Friendly Name: 
                   942B69D4-C2A9-4867-9824-F30032DA6EC8).

TimeCreated      : 12/7/2026 8:44:09 PM
Id               : 69
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : Port 942B69D4-C2A9-4867-9824-F30032DA6EC8 (Friendly Name: 942B69D4-C2A9-4867-9824-F30032DA6EC8) 
                   successfully deleted - switch 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 (Friendly Name: FSE Switch).

TimeCreated      : 12/7/2026 8:44:09 PM
Id               : 233
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : The operation 'Delete' succeeded on nic 
                   3FB6F6B1-1F3B-4FEE-B6AC-983404DA8B5D--FC232FD7-4443-4791-A539-DEEF713EC4D4 (Friendly Name: ), 
                   Instance Id {00000000-0000-0000-0000-000000000000}.

TimeCreated      : 12/7/2026 8:44:09 PM
Id               : 234
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : NIC 3FB6F6B1-1F3B-4FEE-B6AC-983404DA8B5D--FC232FD7-4443-4791-A539-DEEF713EC4D4 successfully 
                   disconnected from port .

TimeCreated      : 12/7/2026 8:44:09 PM
Id               : 71
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : Delete complete for port 2FFC75F5-58A5-4B50-BEE6-6086F0CEB341 (Friendly Name: 
                   2FFC75F5-58A5-4B50-BEE6-6086F0CEB341).

TimeCreated      : 12/7/2026 8:44:09 PM
Id               : 69
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : Port 2FFC75F5-58A5-4B50-BEE6-6086F0CEB341 (Friendly Name: 2FFC75F5-58A5-4B50-BEE6-6086F0CEB341) 
                   successfully deleted - switch 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 (Friendly Name: FSE Switch).

TimeCreated      : 12/7/2026 8:44:09 PM
Id               : 233
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : The operation 'Delete' succeeded on nic 
                   3FB6F6B1-1F3B-4FEE-B6AC-983404DA8B5D--4F991BA6-51EA-4FFC-9480-A11B16BAD236 (Friendly Name: ), 
                   Instance Id {00000000-0000-0000-0000-000000000000}.

TimeCreated      : 12/7/2026 8:44:09 PM
Id               : 234
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : NIC 3FB6F6B1-1F3B-4FEE-B6AC-983404DA8B5D--4F991BA6-51EA-4FFC-9480-A11B16BAD236 successfully 
                   disconnected from port .

TimeCreated      : 12/7/2026 8:44:09 PM
Id               : 234
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : NIC 3FB6F6B1-1F3B-4FEE-B6AC-983404DA8B5D--FC232FD7-4443-4791-A539-DEEF713EC4D4 successfully 
                   disconnected from port .

TimeCreated      : 12/7/2026 8:44:09 PM
Id               : 234
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : NIC 3FB6F6B1-1F3B-4FEE-B6AC-983404DA8B5D--45710E6B-3DA3-44A5-82B9-3ADD6B58C33D successfully 
                   disconnected from port .

TimeCreated      : 12/7/2026 8:43:36 PM
Id               : 16
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Kernel-General
Message          : The access history in hive \??\C:\ProgramData\Packages\Microsoft.WindowsTerminal_8wekyb3d8bbwe\S-1-5
                   -21-3840422290-930780824-3555845770-1003\SystemAppData\Helium\Cache\466c5c5fac73217_COM15.dat was 
                   cleared updating 1 keys and creating 1 modified pages.

TimeCreated      : 12/7/2026 8:43:36 PM
Id               : 16
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Kernel-General
Message          : The access history in hive \??\C:\Users\worki\AppData\Local\Packages\Microsoft.WindowsTerminal_8weky
                   b3d8bbwe\SystemAppData\Helium\UserClasses.dat was cleared updating 9 keys and creating 2 modified 
                   pages.

TimeCreated      : 12/7/2026 8:43:36 PM
Id               : 16
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Kernel-General
Message          : The access history in hive \??\C:\Users\worki\AppData\Local\Packages\Microsoft.WindowsTerminal_8weky
                   b3d8bbwe\SystemAppData\Helium\User.dat was cleared updating 9 keys and creating 1 modified pages.

TimeCreated      : 12/7/2026 8:43:28 PM
Id               : 10016
LevelDisplayName : Warning
ProviderName     : Microsoft-Windows-DistributedCOM
Message          : The application-specific permission settings do not grant Local Activation permission for the COM 
                   Server application with CLSID 
                   {2593F8B9-4EAF-457C-B68A-50F6B8EA6B54}
                    and APPID 
                   {15C20B67-12E7-4BB6-92BB-7AFF07997402}
                    to the user BUCK-WIN10\worki SID (S-1-5-21-3840422290-930780824-3555845770-1003) from address 
                   LocalHost (Using LRPC) running in the application container Unavailable SID (Unavailable). This 
                   security permission can be modified using the Component Services administrative tool.

TimeCreated      : 12/7/2026 8:43:25 PM
Id               : 10010
LevelDisplayName : Error
ProviderName     : Microsoft-Windows-DistributedCOM
Message          : The server Windows.Gaming.GameBar.PresenceServer.Internal.PresenceWriter did not register with DCOM 
                   within the required timeout.

TimeCreated      : 12/7/2026 8:43:19 PM
Id               : 10016
LevelDisplayName : Warning
ProviderName     : Microsoft-Windows-DistributedCOM
Message          : The application-specific permission settings do not grant Local Activation permission for the COM 
                   Server application with CLSID 
                   {2593F8B9-4EAF-457C-B68A-50F6B8EA6B54}
                    and APPID 
                   {15C20B67-12E7-4BB6-92BB-7AFF07997402}
                    to the user BUCK-WIN10\worki SID (S-1-5-21-3840422290-930780824-3555845770-1003) from address 
                   LocalHost (Using LRPC) running in the application container Unavailable SID (Unavailable). This 
                   security permission can be modified using the Component Services administrative tool.

TimeCreated      : 12/7/2026 8:42:37 PM
Id               : 1025
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-TPM-WMI
Message          : The TPM was successfully provisioned and is now ready for use.

TimeCreated      : 12/7/2026 8:42:37 PM
Id               : 102
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : Networking driver in 3FB6F6B1-1F3B-4FEE-B6AC-983404DA8B5D is loaded and the protocol version is 
                   negotiated to the most recent version (Virtual machine ID 3FB6F6B1-1F3B-4FEE-B6AC-983404DA8B5D).

TimeCreated      : 12/7/2026 8:42:37 PM
Id               : 232
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : NIC 3FB6F6B1-1F3B-4FEE-B6AC-983404DA8B5D--4F991BA6-51EA-4FFC-9480-A11B16BAD236 (Friendly Name: ) 
                   successfully connected to port 2FFC75F5-58A5-4B50-BEE6-6086F0CEB341 (Friendly Name: 
                   2FFC75F5-58A5-4B50-BEE6-6086F0CEB341) on switch 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0(Friendly Name: 
                   FSE Switch).

TimeCreated      : 12/7/2026 8:42:37 PM
Id               : 233
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : The operation 'Create' succeeded on nic 
                   3FB6F6B1-1F3B-4FEE-B6AC-983404DA8B5D--4F991BA6-51EA-4FFC-9480-A11B16BAD236 (Friendly Name: ), 
                   Instance Id {00000000-0000-0000-0000-000000000000}.

TimeCreated      : 12/7/2026 8:42:37 PM
Id               : 291
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : RSC offload modified for NIC 
                   3FB6F6B1-1F3B-4FEE-B6AC-983404DA8B5D--4F991BA6-51EA-4FFC-9480-A11B16BAD236 (Friendly Name: ) 
                   Previous IPv4: Disabled, Current IPv4: Disabled, Previous IPv6: Disabled, Current IPv6: Disabled. 
                   Reason: NIC create

TimeCreated      : 12/7/2026 8:42:37 PM
Id               : 67
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : Port 2FFC75F5-58A5-4B50-BEE6-6086F0CEB341 (Friendly Name: 2FFC75F5-58A5-4B50-BEE6-6086F0CEB341) 
                   successfully created on switch 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 (Friendly Name: FSE Switch).

TimeCreated      : 12/7/2026 8:42:37 PM
Id               : 292
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : RSC offload modified for Port 2FFC75F5-58A5-4B50-BEE6-6086F0CEB341 (Friendly Name: 
                   2FFC75F5-58A5-4B50-BEE6-6086F0CEB341) Previous: Disabled, Current: Enabled. Reason: Port create

TimeCreated      : 12/7/2026 8:42:37 PM
Id               : 291
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : RSC offload modified for NIC 
                   3FB6F6B1-1F3B-4FEE-B6AC-983404DA8B5D--FC232FD7-4443-4791-A539-DEEF713EC4D4 (Friendly Name: ) 
                   Previous IPv4: Disabled, Current IPv4: Disabled, Previous IPv6: Disabled, Current IPv6: Disabled. 
                   Reason: NIC connect

TimeCreated      : 12/7/2026 8:42:36 PM
Id               : 102
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : Networking driver in 3FB6F6B1-1F3B-4FEE-B6AC-983404DA8B5D is loaded and the protocol version is 
                   negotiated to the most recent version (Virtual machine ID 3FB6F6B1-1F3B-4FEE-B6AC-983404DA8B5D).

TimeCreated      : 12/7/2026 8:42:36 PM
Id               : 232
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : NIC 3FB6F6B1-1F3B-4FEE-B6AC-983404DA8B5D--FC232FD7-4443-4791-A539-DEEF713EC4D4 (Friendly Name: ) 
                   successfully connected to port 942B69D4-C2A9-4867-9824-F30032DA6EC8 (Friendly Name: 
                   942B69D4-C2A9-4867-9824-F30032DA6EC8) on switch 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0(Friendly Name: 
                   FSE Switch).

TimeCreated      : 12/7/2026 8:42:36 PM
Id               : 233
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : The operation 'Create' succeeded on nic 
                   3FB6F6B1-1F3B-4FEE-B6AC-983404DA8B5D--FC232FD7-4443-4791-A539-DEEF713EC4D4 (Friendly Name: ), 
                   Instance Id {00000000-0000-0000-0000-000000000000}.

TimeCreated      : 12/7/2026 8:42:36 PM
Id               : 291
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : RSC offload modified for NIC 
                   3FB6F6B1-1F3B-4FEE-B6AC-983404DA8B5D--FC232FD7-4443-4791-A539-DEEF713EC4D4 (Friendly Name: ) 
                   Previous IPv4: Disabled, Current IPv4: Disabled, Previous IPv6: Disabled, Current IPv6: Disabled. 
                   Reason: NIC create

TimeCreated      : 12/7/2026 8:42:36 PM
Id               : 67
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : Port 942B69D4-C2A9-4867-9824-F30032DA6EC8 (Friendly Name: 942B69D4-C2A9-4867-9824-F30032DA6EC8) 
                   successfully created on switch 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 (Friendly Name: FSE Switch).

TimeCreated      : 12/7/2026 8:42:36 PM
Id               : 292
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : RSC offload modified for Port 942B69D4-C2A9-4867-9824-F30032DA6EC8 (Friendly Name: 
                   942B69D4-C2A9-4867-9824-F30032DA6EC8) Previous: Disabled, Current: Enabled. Reason: Port create

TimeCreated      : 12/7/2026 8:42:36 PM
Id               : 291
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : RSC offload modified for NIC 
                   3FB6F6B1-1F3B-4FEE-B6AC-983404DA8B5D--45710E6B-3DA3-44A5-82B9-3ADD6B58C33D (Friendly Name: ) 
                   Previous IPv4: Disabled, Current IPv4: Disabled, Previous IPv6: Disabled, Current IPv6: Disabled. 
                   Reason: NIC connect

TimeCreated      : 12/7/2026 8:42:36 PM
Id               : 102
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : Networking driver in 3FB6F6B1-1F3B-4FEE-B6AC-983404DA8B5D is loaded and the protocol version is 
                   negotiated to the most recent version (Virtual machine ID 3FB6F6B1-1F3B-4FEE-B6AC-983404DA8B5D).

TimeCreated      : 12/7/2026 8:42:36 PM
Id               : 232
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : NIC 3FB6F6B1-1F3B-4FEE-B6AC-983404DA8B5D--45710E6B-3DA3-44A5-82B9-3ADD6B58C33D (Friendly Name: ) 
                   successfully connected to port 6C9AAC9E-3296-4441-856F-856344AA8C42 (Friendly Name: 
                   6C9AAC9E-3296-4441-856F-856344AA8C42) on switch 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0(Friendly Name: 
                   FSE Switch).

TimeCreated      : 12/7/2026 8:42:36 PM
Id               : 233
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : The operation 'Create' succeeded on nic 
                   3FB6F6B1-1F3B-4FEE-B6AC-983404DA8B5D--45710E6B-3DA3-44A5-82B9-3ADD6B58C33D (Friendly Name: ), 
                   Instance Id {00000000-0000-0000-0000-000000000000}.

TimeCreated      : 12/7/2026 8:42:36 PM
Id               : 291
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : RSC offload modified for NIC 
                   3FB6F6B1-1F3B-4FEE-B6AC-983404DA8B5D--45710E6B-3DA3-44A5-82B9-3ADD6B58C33D (Friendly Name: ) 
                   Previous IPv4: Disabled, Current IPv4: Disabled, Previous IPv6: Disabled, Current IPv6: Disabled. 
                   Reason: NIC create

TimeCreated      : 12/7/2026 8:42:36 PM
Id               : 67
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : Port 6C9AAC9E-3296-4441-856F-856344AA8C42 (Friendly Name: 6C9AAC9E-3296-4441-856F-856344AA8C42) 
                   successfully created on switch 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 (Friendly Name: FSE Switch).

TimeCreated      : 12/7/2026 8:42:36 PM
Id               : 292
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : RSC offload modified for Port 6C9AAC9E-3296-4441-856F-856344AA8C42 (Friendly Name: 
                   6C9AAC9E-3296-4441-856F-856344AA8C42) Previous: Disabled, Current: Enabled. Reason: Port create

TimeCreated      : 12/7/2026 8:42:36 PM
Id               : 232
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : NIC 45710E6B-3DA3-44A5-82B9-3ADD6B58C33C (Friendly Name: FSE HostVnic) successfully connected to 
                   port 45710E6B-3DA3-44A5-82B9-3ADD6B58C33C (Friendly Name: Host Vnic 
                   45710E6B-3DA3-44A5-82B9-3ADD6B58C33C) on switch 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0(Friendly Name: 
                   FSE Switch).

TimeCreated      : 12/7/2026 8:42:36 PM
Id               : 7
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : Miniport NIC 45710E6B-3DA3-44A5-82B9-3ADD6B58C33C (Friendly Name: FSE HostVnic) successfully 
                   initialized.

TimeCreated      : 12/7/2026 8:42:36 PM
Id               : 291
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : RSC offload modified for NIC 45710E6B-3DA3-44A5-82B9-3ADD6B58C33C (Friendly Name: FSE HostVnic) 
                   Previous IPv4: Disabled, Current IPv4: Disabled, Previous IPv6: Disabled, Current IPv6: Disabled. 
                   Reason: NIC start

TimeCreated      : 12/7/2026 8:42:36 PM
Id               : 233
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : The operation 'Create' succeeded on nic 45710E6B-3DA3-44A5-82B9-3ADD6B58C33C (Friendly Name: FSE 
                   HostVnic), Instance Id {00000000-0000-0000-0000-000000000000}.

TimeCreated      : 12/7/2026 8:42:36 PM
Id               : 291
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : RSC offload modified for NIC 45710E6B-3DA3-44A5-82B9-3ADD6B58C33C (Friendly Name: FSE HostVnic) 
                   Previous IPv4: Disabled, Current IPv4: Disabled, Previous IPv6: Disabled, Current IPv6: Disabled. 
                   Reason: NIC create

TimeCreated      : 12/7/2026 8:42:36 PM
Id               : 264
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : Internal or External Port 45710E6B-3DA3-44A5-82B9-3ADD6B58C33C (Friendly Name: Host Vnic 
                   45710E6B-3DA3-44A5-82B9-3ADD6B58C33C) successfully created on switch 
                   30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 (Friendly Name: FSE Switch).

TimeCreated      : 12/7/2026 8:42:36 PM
Id               : 292
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : RSC offload modified for Port 45710E6B-3DA3-44A5-82B9-3ADD6B58C33C (Friendly Name: Host Vnic 
                   45710E6B-3DA3-44A5-82B9-3ADD6B58C33C) Previous: Disabled, Current: Enabled. Reason: Port create

TimeCreated      : 12/7/2026 8:42:36 PM
Id               : 7036
LevelDisplayName : Information
ProviderName     : VfpExt
Message          : The  service entered the Filter restart complete state.

TimeCreated      : 12/7/2026 8:42:36 PM
Id               : 7036
LevelDisplayName : Information
ProviderName     : VfpExt
Message          : The  service entered the Filter restart start state.

TimeCreated      : 12/7/2026 8:42:36 PM
Id               : 7036
LevelDisplayName : Information
ProviderName     : VfpExt
Message          : The  service entered the Filter attach complete state.

TimeCreated      : 12/7/2026 8:42:36 PM
Id               : 7036
LevelDisplayName : Information
ProviderName     : VfpExt
Message          : The  service entered the Filter attach start state.

TimeCreated      : 12/7/2026 8:42:36 PM
Id               : 9
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : Switch 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 (Friendly Name: FSE Switch) successfully initialized.

TimeCreated      : 12/7/2026 8:42:36 PM
Id               : 232
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : NIC 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 (Friendly Name: FSE Switch) successfully connected to port 
                   30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 (Friendly Name: FSE Switch) on switch 
                   30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0(Friendly Name: FSE Switch).

TimeCreated      : 12/7/2026 8:42:36 PM
Id               : 233
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : The operation 'Create' succeeded on nic 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 (Friendly Name: FSE 
                   Switch), Instance Id {00000000-0000-0000-0000-000000000000}.

TimeCreated      : 12/7/2026 8:42:36 PM
Id               : 291
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : RSC offload modified for NIC 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 (Friendly Name: FSE Switch) 
                   Previous IPv4: Disabled, Current IPv4: Disabled, Previous IPv6: Disabled, Current IPv6: Disabled. 
                   Reason: NIC create

TimeCreated      : 12/7/2026 8:42:36 PM
Id               : 67
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : Port 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 (Friendly Name: FSE Switch) successfully created on 
                   switch 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 (Friendly Name: FSE Switch).

TimeCreated      : 12/7/2026 8:42:36 PM
Id               : 292
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : RSC offload modified for Port 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 (Friendly Name: FSE Switch) 
                   Previous: Disabled, Current: Enabled. Reason: Port create

TimeCreated      : 12/7/2026 8:42:35 PM
Id               : 1282
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-TPM-WMI
Message          : The TBS device identifier has been generated.

TimeCreated      : 12/7/2026 8:42:33 PM
Id               : 113
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-HttpService
Message          : Attempted to add URL (http://*:5357/985f2f2e-1fa9-40eb-8630-11dce1b52f08/) to URL group 
                   (0xFE00000220000001). Status: 0x0. Process Id 0x2D20 Executable path 
                   \Device\HarddiskVolume3\Windows\System32\svchost.exe, User S-1-5-19

TimeCreated      : 12/7/2026 8:42:33 PM
Id               : 111
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-HttpService
Message          : Create URL group 0xFE00000220000001. Status 0x0. Process Id 0x2D20 Executable path 
                   \Device\HarddiskVolume3\Windows\System32\svchost.exe, User S-1-5-19

TimeCreated      : 12/7/2026 8:42:32 PM
Id               : 6
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-FilterManager
Message          : File System Filter 'gameflt' (10.0, ?2090?-?10?-?22T13:39:43.000000000Z) has successfully loaded 
                   and registered with Filter Manager.

TimeCreated      : 12/7/2026 8:42:32 PM
Id               : 18
LevelDisplayName : Information
ProviderName     : TPM
Message          : This event triggers the Trusted Platform Module (TPM) provisioning/status check to run.

TimeCreated      : 12/7/2026 8:42:31 PM
Id               : 1014
LevelDisplayName : Warning
ProviderName     : Microsoft-Windows-DNS-Client
Message          : Name resolution for the name wpad timed out after none of the configured DNS servers responded. 
                   Client PID 4016.

TimeCreated      : 12/7/2026 8:42:31 PM
Id               : 32
LevelDisplayName : Information
ProviderName     : e1rexpress
Message          : Intel(R) I211 Gigabit Network Connection
                    Network link has been established at 1Gbps full duplex.
                   

TimeCreated      : 12/7/2026 8:42:31 PM
Id               : 2042
LevelDisplayName : Error
ProviderName     : Microsoft-Windows-Windows Firewall With Advanced Security
Message          : Config Read Failed
                   
                   Config:	18
                   Error:	Access is denied.

TimeCreated      : 12/7/2026 8:42:31 PM
Id               : 2042
LevelDisplayName : Error
ProviderName     : Microsoft-Windows-Windows Firewall With Advanced Security
Message          : Config Read Failed
                   
                   Config:	18
                   Error:	Access is denied.

TimeCreated      : 12/7/2026 8:42:31 PM
Id               : 10016
LevelDisplayName : Warning
ProviderName     : Microsoft-Windows-DistributedCOM
Message          : The application-specific permission settings do not grant Local Activation permission for the COM 
                   Server application with CLSID 
                   {6B3B8D23-FA8D-40B9-8DBD-B950333E2C52}
                    and APPID 
                   {4839DDB7-58C2-48F5-8283-E1D1807D0D7D}
                    to the user NT AUTHORITY\LOCAL SERVICE SID (S-1-5-19) from address LocalHost (Using LRPC) running 
                   in the application container Unavailable SID (Unavailable). This security permission can be 
                   modified using the Component Services administrative tool.

TimeCreated      : 12/7/2026 8:42:31 PM
Id               : 10016
LevelDisplayName : Warning
ProviderName     : Microsoft-Windows-DistributedCOM
Message          : The application-specific permission settings do not grant Local Activation permission for the COM 
                   Server application with CLSID 
                   {6B3B8D23-FA8D-40B9-8DBD-B950333E2C52}
                    and APPID 
                   {4839DDB7-58C2-48F5-8283-E1D1807D0D7D}
                    to the user NT AUTHORITY\LOCAL SERVICE SID (S-1-5-19) from address LocalHost (Using LRPC) running 
                   in the application container Unavailable SID (Unavailable). This security permission can be 
                   modified using the Component Services administrative tool.

TimeCreated      : 12/7/2026 8:42:31 PM
Id               : 10001
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-WLAN-AutoConfig
Message          : WLAN Extensibility Module has successfully started.
                   
                   Module Path: C:\WINDOWS\system32\IntelIHVRouter04.dll
                   

TimeCreated      : 12/7/2026 8:42:31 PM
Id               : 4000
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-WLAN-AutoConfig
Message          : WLAN AutoConfig service has successfully started.
                   

TimeCreated      : 12/7/2026 8:42:31 PM
Id               : 7026
LevelDisplayName : Information
ProviderName     : Service Control Manager
Message          : The following boot-start or system-start driver(s) did not load: 
                   dam
                   gvm
                   uiomap
                   wesp

TimeCreated      : 12/7/2026 8:42:30 PM
Id               : 7001
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Winlogon
Message          : User Logon Notification for Customer Experience Improvement Program

TimeCreated      : 12/7/2026 8:42:30 PM
Id               : 1038
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-TPM-WMI
Message          : Pre-attestation health checks confirm that the device is expected to pass attestation.
                    Please see C:\WINDOWS\Logs\MeasuredBoot\0000000211-0000000000.json for detailed information on 
                   what checks were made.

TimeCreated      : 12/7/2026 8:42:30 PM
Id               : 1041
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-TPM-WMI
Message          : Pre-attestation health check detailed information: {"Version":2,"HealthStatus":"Attestable","Require
                   d":[{"Field":"TpmPresent","Value":true,"DesiredValue":true},{"Field":"TpmMeetsMinimumVersion","Value
                   ":true,"DesiredValue":true},{"Field":"TpmIsResponsive","Value":true,"DesiredValue":true},{"Field":"A
                   ttestationCertIsAvailable","Value":true,"DesiredValue":true},{"Field":"TcgLogFound","Value":true,"De
                   siredValue":true}],"Expected":[{"Field":"PcrsMatchTcgLog","Value":true,"DesiredValue":true}],"Inform
                   ational":[{"Field":"SecureBootEnabled","ValueFromComputer":true,"ValueFromTcgLog":true,"DesiredValue
                   ":true,"TcgValueIsVerifiable":true},{"Field":"VirtualSecureMemory","ValueFromComputer":false,"ValueF
                   romTcgLog":false,"DesiredValue":true,"TcgValueIsVerifiable":true},{"Field":"SecureCorePCCompliant","
                   ValueFromComputer":false,"ValueFromTcgLog":false,"DesiredValue":true,"TcgValueIsVerifiable":true},{"
                   Field":"MostRecentBootTcgLogFoundInFileSystem","Value":true,"DesiredValue":true},{"Field":"CurrentTc
                   gLogFoundInFileSystem","Value":true,"DesiredValue":true},{"Field":"EkCertRsa2048IsAvailable","Value"
                   :true,"DesiredValue":true},{"Field":"EkCertEccP256IsAvailable","Value":true,"DesiredValue":true},{"F
                   ield":"EkCertEccP384IsAvailable","Value":false,"DesiredValue":true},{"Field":"WindowsAikCertRsa2048I
                   sAvailable","Value":false,"DesiredValue":true},{"Field":"WindowsAikCertEccP256IsAvailable","Value":f
                   alse,"DesiredValue":true},{"Field":"WindowsAikCertEccP384IsAvailable","Value":false,"DesiredValue":t
                   rue}]}

TimeCreated      : 12/7/2026 8:42:29 PM
Id               : 1
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-IsolatedUserMode
Message          : Secure Trustlet \??\C:\WINDOWS\System32\NgcIso.exe Id 6 and Pid 6920 started with status 
                   STATUS_SUCCESS.

TimeCreated      : 12/7/2026 8:42:29 PM
Id               : 5
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-IsolatedUserMode
Message          : Secure Trustlet NULL Id 0 and Pid 0 started with status STATUS_SUCCESS.

TimeCreated      : 12/7/2026 8:42:29 PM
Id               : 62
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : Switch 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 (Friendly Name: FSE Switch) successfully deleted.

TimeCreated      : 12/7/2026 8:42:29 PM
Id               : 233
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : The operation 'Delete' succeeded on nic 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 (Friendly Name: FSE 
                   Switch), Instance Id {00000000-0000-0000-0000-000000000000}.

TimeCreated      : 12/7/2026 8:42:29 PM
Id               : 71
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : Delete complete for port 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 (Friendly Name: FSE Switch).

TimeCreated      : 12/7/2026 8:42:29 PM
Id               : 69
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : Port 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 (Friendly Name: FSE Switch) successfully deleted - switch 
                   30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 (Friendly Name: FSE Switch).

TimeCreated      : 12/7/2026 8:42:29 PM
Id               : 234
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : NIC 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 successfully disconnected from port 
                   30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0.

TimeCreated      : 12/7/2026 8:42:29 PM
Id               : 12
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-UserModePowerService
Message          : Process C:\Windows\System32\DriverStore\FileRepository\u0198974.inf_amd64_dcac9659486b668a\B025819\a
                   tieclxx.exe (process ID:2212) reset policy scheme from {9897998c-92de-4669-853f-b7cd3ecb2790} to 
                   {9897998c-92de-4669-853f-b7cd3ecb2790}

TimeCreated      : 12/7/2026 8:42:29 PM
Id               : 7036
LevelDisplayName : Information
ProviderName     : VfpExt
Message          : The  service entered the Filter detach complete state.

TimeCreated      : 12/7/2026 8:42:29 PM
Id               : 7036
LevelDisplayName : Information
ProviderName     : VfpExt
Message          : The  service entered the Filter detach start state.

TimeCreated      : 12/7/2026 8:42:29 PM
Id               : 7036
LevelDisplayName : Information
ProviderName     : VfpExt
Message          : The  service entered the Filter pause complete state.

TimeCreated      : 12/7/2026 8:42:29 PM
Id               : 7036
LevelDisplayName : Information
ProviderName     : VfpExt
Message          : The  service entered the Filter pause start state.

TimeCreated      : 12/7/2026 8:42:28 PM
Id               : 71
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : Delete complete for port 45710E6B-3DA3-44A5-82B9-3ADD6B58C33C (Friendly Name: Host Vnic 
                   45710E6B-3DA3-44A5-82B9-3ADD6B58C33C).

TimeCreated      : 12/7/2026 8:42:28 PM
Id               : 69
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : Port 45710E6B-3DA3-44A5-82B9-3ADD6B58C33C (Friendly Name: Host Vnic 
                   45710E6B-3DA3-44A5-82B9-3ADD6B58C33C) successfully deleted - switch 
                   30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 (Friendly Name: FSE Switch).

TimeCreated      : 12/7/2026 8:42:28 PM
Id               : 233
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : The operation 'Delete' succeeded on nic 45710E6B-3DA3-44A5-82B9-3ADD6B58C33C (Friendly Name: FSE 
                   HostVnic), Instance Id {03a985c7-761d-432a-9481-45cee8649404}.

TimeCreated      : 12/7/2026 8:42:28 PM
Id               : 234
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : NIC 45710E6B-3DA3-44A5-82B9-3ADD6B58C33C successfully disconnected from port .

TimeCreated      : 12/7/2026 8:42:28 PM
Id               : 18
LevelDisplayName : Error
ProviderName     : Microsoft-Windows-WHEA-Logger
Message          : A fatal hardware error has occurred.
                   
                   Reported by component: Processor Core
                   Error Source: Machine Check Exception
                   Error Type: Cache Hierarchy Error
                   Processor APIC ID: 4
                   
                   The details view of this entry contains further information.

TimeCreated      : 12/7/2026 8:42:28 PM
Id               : 112
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-HttpService
Message          : Attempted to reserve URL http://+:10246/MDEServer/. Status 0x0. Process Id 0x4 Executable path , 
                   User S-1-5-18

TimeCreated      : 12/7/2026 8:42:28 PM
Id               : 112
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-HttpService
Message          : Attempted to reserve URL https://+:3392/rdp/. Status 0x0. Process Id 0x4 Executable path , User 
                   S-1-5-18

TimeCreated      : 12/7/2026 8:42:28 PM
Id               : 112
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-HttpService
Message          : Attempted to reserve URL http://+:10243/WMPNSSv4/. Status 0x0. Process Id 0x4 Executable path , 
                   User S-1-5-18

TimeCreated      : 12/7/2026 8:42:28 PM
Id               : 112
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-HttpService
Message          : Attempted to reserve URL https://+:10245/WMPNSSv4/. Status 0x0. Process Id 0x4 Executable path , 
                   User S-1-5-18

TimeCreated      : 12/7/2026 8:42:28 PM
Id               : 112
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-HttpService
Message          : Attempted to reserve URL http://+:10247/apps/. Status 0x0. Process Id 0x4 Executable path , User 
                   S-1-5-18

TimeCreated      : 12/7/2026 8:42:28 PM
Id               : 112
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-HttpService
Message          : Attempted to reserve URL https://+:443/sra_{BA195980-CD49-458b-9E23-C84EE0ADCD75}/. Status 0x0. 
                   Process Id 0x4 Executable path , User S-1-5-18

TimeCreated      : 12/7/2026 8:42:28 PM
Id               : 112
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-HttpService
Message          : Attempted to reserve URL http://+:3387/rdp/. Status 0x0. Process Id 0x4 Executable path , User 
                   S-1-5-18

TimeCreated      : 12/7/2026 8:42:28 PM
Id               : 112
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-HttpService
Message          : Attempted to reserve URL http://+:5985/wsman/. Status 0x0. Process Id 0x4 Executable path , User 
                   S-1-5-18

TimeCreated      : 12/7/2026 8:42:28 PM
Id               : 112
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-HttpService
Message          : Attempted to reserve URL http://+:47001/wsman/. Status 0x0. Process Id 0x4 Executable path , User 
                   S-1-5-18

TimeCreated      : 12/7/2026 8:42:28 PM
Id               : 112
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-HttpService
Message          : Attempted to reserve URL https://+:5986/wsman/. Status 0x0. Process Id 0x4 Executable path , User 
                   S-1-5-18

TimeCreated      : 12/7/2026 8:42:28 PM
Id               : 112
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-HttpService
Message          : Attempted to reserve URL http://*:2869/. Status 0x0. Process Id 0x4 Executable path , User S-1-5-18

TimeCreated      : 12/7/2026 8:42:28 PM
Id               : 112
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-HttpService
Message          : Attempted to reserve URL https://*:5358/. Status 0x0. Process Id 0x4 Executable path , User S-1-5-18

TimeCreated      : 12/7/2026 8:42:28 PM
Id               : 112
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-HttpService
Message          : Attempted to reserve URL http://+:80/Temporary_Listen_Addresses/. Status 0x0. Process Id 0x4 
                   Executable path , User S-1-5-18

TimeCreated      : 12/7/2026 8:42:28 PM
Id               : 112
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-HttpService
Message          : Attempted to reserve URL http://*:5357/. Status 0x0. Process Id 0x4 Executable path , User S-1-5-18

TimeCreated      : 12/7/2026 8:42:28 PM
Id               : 51046
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-DHCPv6-Client
Message          : DHCPv6 client service is started

TimeCreated      : 12/7/2026 8:42:28 PM
Id               : 50036
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Dhcp-Client
Message          : DHCPv4 client service is started

TimeCreated      : 12/7/2026 8:42:28 PM
Id               : 50103
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Dhcp-Client
Message          : DHCPv4 client registered for shutdown notification

TimeCreated      : 12/7/2026 8:42:28 PM
Id               : 50036
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Dhcp-Client
Message          : DHCPv4 client service is started

TimeCreated      : 12/7/2026 8:42:28 PM
Id               : 6
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-FilterManager
Message          : File System Filter 'bindflt' (10.0, ?2028?-?09?-?28T09:14:06.000000000Z) has successfully loaded 
                   and registered with Filter Manager.

TimeCreated      : 12/7/2026 8:42:28 PM
Id               : 6
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-FilterManager
Message          : File System Filter 'storqosflt' (10.0, ?2067?-?11?-?03T12:36:41.000000000Z) has successfully loaded 
                   and registered with Filter Manager.

TimeCreated      : 12/7/2026 8:42:28 PM
Id               : 6
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-FilterManager
Message          : File System Filter 'UnionFS' (10.0, ?2088?-?09?-?07T05:27:24.000000000Z) has successfully loaded 
                   and registered with Filter Manager.

TimeCreated      : 12/7/2026 8:42:28 PM
Id               : 6
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-FilterManager
Message          : File System Filter 'CldFlt' (10.0, ?1984?-?12?-?06T12:04:43.000000000Z) has successfully loaded and 
                   registered with Filter Manager.

TimeCreated      : 12/7/2026 8:42:28 PM
Id               : 1
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-FilterManager
Message          : File System Filter 'CldFlt' (Version 10.0, ?1984?-?12?-?06T12:04:43.000000000Z) unloaded 
                   successfully.

TimeCreated      : 12/7/2026 8:42:28 PM
Id               : 6
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-FilterManager
Message          : File System Filter 'CldFlt' (10.0, ?1984?-?12?-?06T12:04:43.000000000Z) has successfully loaded and 
                   registered with Filter Manager.

TimeCreated      : 12/7/2026 8:42:28 PM
Id               : 6
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-FilterManager
Message          : File System Filter 'luafv' (10.0, ?1993?-?06?-?20T01:02:51.000000000Z) has successfully loaded and 
                   registered with Filter Manager.

TimeCreated      : 12/7/2026 8:42:28 PM
Id               : 6
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-FilterManager
Message          : File System Filter 'wcifs' (10.0, ?2070?-?05?-?13T19:26:18.000000000Z) has successfully loaded and 
                   registered with Filter Manager.

TimeCreated      : 12/7/2026 8:42:28 PM
Id               : 6
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-FilterManager
Message          : File System Filter 'bfs' (10.0, ?1993?-?08?-?07T02:03:22.000000000Z) has successfully loaded and 
                   registered with Filter Manager.

TimeCreated      : 12/7/2026 8:42:27 PM
Id               : 1
LevelDisplayName : Information
ProviderName     : Parsec Virtual Display Driver
Message          : Device attached (obj: 0xfffffda90cd1d538, status: STATUS_SUCCESS)

TimeCreated      : 12/7/2026 8:42:27 PM
Id               : 16983
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Directory-Services-SAM
Message          : The security account manager is now logging periodic summary events for remote clients that call 
                   legacy password change or set RPC methods.
                   
                   For more information please see https://go.microsoft.com/fwlink/?linkid=2150956.
                   

TimeCreated      : 12/7/2026 8:42:27 PM
Id               : 16977
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Directory-Services-SAM
Message          : The domain is configured with the following minimum password length-related settings.
                   
                   MinimumPasswordLength: 0
                   
                   RelaxMinimumPasswordLengthLimits: 0
                   
                   MinimumPasswordLengthAudit: -1
                   
                   For more information see https://go.microsoft.com/fwlink/?LinkId=2097191.
                   

TimeCreated      : 12/7/2026 8:42:27 PM
Id               : 16962
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Directory-Services-SAM
Message          : Remote calls to the SAM database are being restricted using the default security descriptor: 
                   O:SYG:SYD:(A;;RC;;;BA).
                   For more information please see http://go.microsoft.com/fwlink/?LinkId=787651.

TimeCreated      : 12/7/2026 8:42:27 PM
Id               : 5
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-IsolatedUserMode
Message          : Secure Trustlet NULL Id 0 and Pid 0 started with status STATUS_SUCCESS.

TimeCreated      : 12/7/2026 8:42:27 PM
Id               : 27
LevelDisplayName : Warning
ProviderName     : e1rexpress
Message          : Intel(R) I211 Gigabit Network Connection
                    Network link is disconnected.
                   

TimeCreated      : 12/7/2026 8:42:27 PM
Id               : 6156
LevelDisplayName : Information
ProviderName     : LsaSrv
Message          : Credential Guard auto enablement status.
                   
                   Hardware Requirements for Virtualization Based Security:	1
                   Domain Joined:	0
                   Azure AD Joined:	0
                    Licensed for Credential Guard:	0
                   Domain Controller:	0

TimeCreated      : 12/7/2026 8:42:27 PM
Id               : 12
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Wininit
Message          : LSASS.exe was started as a protected process with level: 4.

TimeCreated      : 12/7/2026 8:42:27 PM
Id               : 18
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Wininit
Message          : VBS Key Isolation was started and will protect VSM-isolated keys.

TimeCreated      : 12/7/2026 8:42:27 PM
Id               : 1
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-IsolatedUserMode
Message          : Secure Trustlet \??\C:\WINDOWS\system32\lsaiso.exe Id 1 and Pid 1360 started with status 
                   STATUS_SUCCESS.

TimeCreated      : 12/7/2026 8:42:27 PM
Id               : 5
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-IsolatedUserMode
Message          : Secure Trustlet NULL Id 0 and Pid 0 started with status STATUS_SUCCESS.

TimeCreated      : 12/7/2026 8:42:27 PM
Id               : 14
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Wininit
Message          : Credential Guard configuration:
                   
                   Registry Configuration: 0x0
                   Test Configuration: 0
                   Auto Enablement: 0

TimeCreated      : 12/7/2026 8:42:27 PM
Id               : 23
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Wininit
Message          : Boot App Anti-Rollback: Initialize Completed with status:
                   HRESULT: The operation completed successfully.
                   New timer needed: false
                   New timer waiting for system update completion: false
                   Previous latch timer exists but disabled by registry: false
                   

TimeCreated      : 12/7/2026 8:42:27 PM
Id               : 25
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Wininit
Message          : Boot App Anti-Rollback: Previous timer resumed with status:
                   
                   HRESULT: The operation completed successfully.
                   Previous timer present: true
                   Start time: ?2026?-?10?-?13T17:39:24.365827000Z
                   Grace period: 51840000000000
                   Attempted recovery enforcement succeeded: false
                   

TimeCreated      : 12/7/2026 8:42:27 PM
Id               : 24
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Wininit
Message          : Boot App Anti-Rollback: Timer start completed with status:
                   
                   Win32Error: 0
                   Start time: ?2026?-?10?-?13T17:39:24.365827000Z
                   Grace period: 51840000000000
                   Due time: ?2026?-?12?-?12T17:39:24.365827000Z
                   

TimeCreated      : 12/7/2026 8:42:27 PM
Id               : 19
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Wininit
Message          : Virtualization Based Security new timer creation status
                   
                   HRESULT: The operation completed successfully.
                   New latch timer needed: false
                   New latch timer waiting for system update completion: false
                   Previous latch timer exists but disabled by registry: false
                   Policy file exists: false
                   

TimeCreated      : 12/7/2026 8:42:26 PM
Id               : 18
LevelDisplayName : Information
ProviderName     : BTHUSB
Message          : Windows cannot store Bluetooth authentication codes (link keys) on the local adapter. Bluetooth 
                   keyboards might not work in the system BIOS during startup.

TimeCreated      : 12/7/2026 8:42:26 PM
Id               : 24
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Kernel-General
Message          : The time zone information was refreshed with exit reason 0. Current time zone bias is 360.

TimeCreated      : 12/7/2026 8:42:25 PM
Id               : 98
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Ntfs
Message          : Volume \\?\Volume{ea16331b-444a-4c3f-adf0-3903d72868c7} (\Device\HarddiskVolume4) is healthy.  No 
                   action is needed.

TimeCreated      : 12/7/2026 8:42:25 PM
Id               : 7010
LevelDisplayName : Information
ProviderName     : Netwtw04
Message          : 7010 - driver enabled (miniport init)

TimeCreated      : 12/7/2026 8:42:25 PM
Id               : 7012
LevelDisplayName : Information
ProviderName     : Netwtw04
Message          : 7012 - radio OFF

TimeCreated      : 12/7/2026 8:42:25 PM
Id               : 7036
LevelDisplayName : Information
ProviderName     : Netwtw04
Message          : The \Device\NDMP3 service entered the Intel(R) Dual Band Wireless-AC 3168 state.

TimeCreated      : 12/7/2026 8:42:25 PM
Id               : 7036
LevelDisplayName : Information
ProviderName     : VfpExt
Message          : The  service entered the Filter restart complete state.

TimeCreated      : 12/7/2026 8:42:25 PM
Id               : 7036
LevelDisplayName : Information
ProviderName     : VfpExt
Message          : The  service entered the Filter restart start state.

TimeCreated      : 12/7/2026 8:42:25 PM
Id               : 7036
LevelDisplayName : Information
ProviderName     : VfpExt
Message          : The  service entered the Filter attach complete state.

TimeCreated      : 12/7/2026 8:42:25 PM
Id               : 7036
LevelDisplayName : Information
ProviderName     : VfpExt
Message          : The  service entered the Filter attach start state.

TimeCreated      : 12/7/2026 8:42:25 PM
Id               : 55
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Kernel-Processor-Power
Message          : Processor 11 in group 0 exposes the following power management capabilities:
                   
                   Idle state type: ACPI Idle (C) States (2 state(s))
                   
                   Performance state type: ACPI Collaborative Processor Performance Control
                   Nominal Frequency (MHz): 3593
                   Maximum performance percentage: 116
                   Minimum performance percentage: 61
                   Minimum throttle percentage: 15

TimeCreated      : 12/7/2026 8:42:25 PM
Id               : 55
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Kernel-Processor-Power
Message          : Processor 10 in group 0 exposes the following power management capabilities:
                   
                   Idle state type: ACPI Idle (C) States (2 state(s))
                   
                   Performance state type: ACPI Collaborative Processor Performance Control
                   Nominal Frequency (MHz): 3593
                   Maximum performance percentage: 116
                   Minimum performance percentage: 61
                   Minimum throttle percentage: 15

TimeCreated      : 12/7/2026 8:42:25 PM
Id               : 55
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Kernel-Processor-Power
Message          : Processor 9 in group 0 exposes the following power management capabilities:
                   
                   Idle state type: ACPI Idle (C) States (2 state(s))
                   
                   Performance state type: ACPI Collaborative Processor Performance Control
                   Nominal Frequency (MHz): 3593
                   Maximum performance percentage: 120
                   Minimum performance percentage: 61
                   Minimum throttle percentage: 15

TimeCreated      : 12/7/2026 8:42:25 PM
Id               : 55
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Kernel-Processor-Power
Message          : Processor 8 in group 0 exposes the following power management capabilities:
                   
                   Idle state type: ACPI Idle (C) States (2 state(s))
                   
                   Performance state type: ACPI Collaborative Processor Performance Control
                   Nominal Frequency (MHz): 3593
                   Maximum performance percentage: 120
                   Minimum performance percentage: 61
                   Minimum throttle percentage: 15

TimeCreated      : 12/7/2026 8:42:25 PM
Id               : 55
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Kernel-Processor-Power
Message          : Processor 7 in group 0 exposes the following power management capabilities:
                   
                   Idle state type: ACPI Idle (C) States (2 state(s))
                   
                   Performance state type: ACPI Collaborative Processor Performance Control
                   Nominal Frequency (MHz): 3593
                   Maximum performance percentage: 123
                   Minimum performance percentage: 61
                   Minimum throttle percentage: 15

TimeCreated      : 12/7/2026 8:42:25 PM
Id               : 55
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Kernel-Processor-Power
Message          : Processor 6 in group 0 exposes the following power management capabilities:
                   
                   Idle state type: ACPI Idle (C) States (2 state(s))
                   
                   Performance state type: ACPI Collaborative Processor Performance Control
                   Nominal Frequency (MHz): 3593
                   Maximum performance percentage: 123
                   Minimum performance percentage: 61
                   Minimum throttle percentage: 15

TimeCreated      : 12/7/2026 8:42:25 PM
Id               : 55
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Kernel-Processor-Power
Message          : Processor 5 in group 0 exposes the following power management capabilities:
                   
                   Idle state type: ACPI Idle (C) States (2 state(s))
                   
                   Performance state type: ACPI Collaborative Processor Performance Control
                   Nominal Frequency (MHz): 3593
                   Maximum performance percentage: 130
                   Minimum performance percentage: 61
                   Minimum throttle percentage: 15

TimeCreated      : 12/7/2026 8:42:25 PM
Id               : 55
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Kernel-Processor-Power
Message          : Processor 4 in group 0 exposes the following power management capabilities:
                   
                   Idle state type: ACPI Idle (C) States (2 state(s))
                   
                   Performance state type: ACPI Collaborative Processor Performance Control
                   Nominal Frequency (MHz): 3593
                   Maximum performance percentage: 130
                   Minimum performance percentage: 61
                   Minimum throttle percentage: 15

TimeCreated      : 12/7/2026 8:42:25 PM
Id               : 55
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Kernel-Processor-Power
Message          : Processor 3 in group 0 exposes the following power management capabilities:
                   
                   Idle state type: ACPI Idle (C) States (2 state(s))
                   
                   Performance state type: ACPI Collaborative Processor Performance Control
                   Nominal Frequency (MHz): 3593
                   Maximum performance percentage: 127
                   Minimum performance percentage: 61
                   Minimum throttle percentage: 15

TimeCreated      : 12/7/2026 8:42:25 PM
Id               : 98
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Ntfs
Message          : Volume D: (\Device\HarddiskVolume6) is healthy.  No action is needed.

TimeCreated      : 12/7/2026 8:42:25 PM
Id               : 55
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Kernel-Processor-Power
Message          : Processor 2 in group 0 exposes the following power management capabilities:
                   
                   Idle state type: ACPI Idle (C) States (2 state(s))
                   
                   Performance state type: ACPI Collaborative Processor Performance Control
                   Nominal Frequency (MHz): 3593
                   Maximum performance percentage: 127
                   Minimum performance percentage: 61
                   Minimum throttle percentage: 15

TimeCreated      : 12/7/2026 8:42:25 PM
Id               : 55
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Kernel-Processor-Power
Message          : Processor 1 in group 0 exposes the following power management capabilities:
                   
                   Idle state type: ACPI Idle (C) States (2 state(s))
                   
                   Performance state type: ACPI Collaborative Processor Performance Control
                   Nominal Frequency (MHz): 3593
                   Maximum performance percentage: 130
                   Minimum performance percentage: 61
                   Minimum throttle percentage: 15

TimeCreated      : 12/7/2026 8:42:25 PM
Id               : 55
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Kernel-Processor-Power
Message          : Processor 0 in group 0 exposes the following power management capabilities:
                   
                   Idle state type: ACPI Idle (C) States (2 state(s))
                   
                   Performance state type: ACPI Collaborative Processor Performance Control
                   Nominal Frequency (MHz): 3593
                   Maximum performance percentage: 130
                   Minimum performance percentage: 61
                   Minimum throttle percentage: 15

TimeCreated      : 12/7/2026 8:42:25 PM
Id               : 5
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : Miniport NIC 45710E6B-3DA3-44A5-82B9-3ADD6B58C33C (Friendly Name: FSE HostVnic) successfully enabled

TimeCreated      : 12/7/2026 8:42:25 PM
Id               : 232
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : NIC 45710E6B-3DA3-44A5-82B9-3ADD6B58C33C (Friendly Name: FSE HostVnic) successfully connected to 
                   port 45710E6B-3DA3-44A5-82B9-3ADD6B58C33C (Friendly Name: Host Vnic 
                   45710E6B-3DA3-44A5-82B9-3ADD6B58C33C) on switch 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0(Friendly Name: 
                   FSE Switch).

TimeCreated      : 12/7/2026 8:42:25 PM
Id               : 7
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : Miniport NIC 45710E6B-3DA3-44A5-82B9-3ADD6B58C33C (Friendly Name: FSE HostVnic) successfully 
                   initialized.

TimeCreated      : 12/7/2026 8:42:25 PM
Id               : 291
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : RSC offload modified for NIC 45710E6B-3DA3-44A5-82B9-3ADD6B58C33C (Friendly Name: FSE HostVnic) 
                   Previous IPv4: Disabled, Current IPv4: Disabled, Previous IPv6: Disabled, Current IPv6: Disabled. 
                   Reason: NIC start

TimeCreated      : 12/7/2026 8:42:25 PM
Id               : 233
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : The operation 'Create' succeeded on nic 45710E6B-3DA3-44A5-82B9-3ADD6B58C33C (Friendly Name: FSE 
                   HostVnic), Instance Id {00000000-0000-0000-0000-000000000000}.

TimeCreated      : 12/7/2026 8:42:25 PM
Id               : 291
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : RSC offload modified for NIC 45710E6B-3DA3-44A5-82B9-3ADD6B58C33C (Friendly Name: FSE HostVnic) 
                   Previous IPv4: Disabled, Current IPv4: Disabled, Previous IPv6: Disabled, Current IPv6: Disabled. 
                   Reason: NIC create

TimeCreated      : 12/7/2026 8:42:25 PM
Id               : 264
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : Internal or External Port 45710E6B-3DA3-44A5-82B9-3ADD6B58C33C (Friendly Name: Host Vnic 
                   45710E6B-3DA3-44A5-82B9-3ADD6B58C33C) successfully created on switch 
                   30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 (Friendly Name: FSE Switch).

TimeCreated      : 12/7/2026 8:42:25 PM
Id               : 292
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : RSC offload modified for Port 45710E6B-3DA3-44A5-82B9-3ADD6B58C33C (Friendly Name: Host Vnic 
                   45710E6B-3DA3-44A5-82B9-3ADD6B58C33C) Previous: Disabled, Current: Enabled. Reason: Port create

TimeCreated      : 12/7/2026 8:42:25 PM
Id               : 9
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : Switch 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 (Friendly Name: FSE Switch) successfully initialized.

TimeCreated      : 12/7/2026 8:42:25 PM
Id               : 232
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : NIC 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 (Friendly Name: FSE Switch) successfully connected to port 
                   30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 (Friendly Name: FSE Switch) on switch 
                   30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0(Friendly Name: FSE Switch).

TimeCreated      : 12/7/2026 8:42:25 PM
Id               : 233
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : The operation 'Create' succeeded on nic 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 (Friendly Name: FSE 
                   Switch), Instance Id {00000000-0000-0000-0000-000000000000}.

TimeCreated      : 12/7/2026 8:42:25 PM
Id               : 291
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : RSC offload modified for NIC 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 (Friendly Name: FSE Switch) 
                   Previous IPv4: Disabled, Current IPv4: Disabled, Previous IPv6: Disabled, Current IPv6: Disabled. 
                   Reason: NIC create

TimeCreated      : 12/7/2026 8:42:25 PM
Id               : 67
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : Port 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 (Friendly Name: FSE Switch) successfully created on 
                   switch 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 (Friendly Name: FSE Switch).

TimeCreated      : 12/7/2026 8:42:25 PM
Id               : 292
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : RSC offload modified for Port 30BE601B-A2AB-4EDC-9AD5-9D2600CF7CF0 (Friendly Name: FSE Switch) 
                   Previous: Disabled, Current: Enabled. Reason: Port create

TimeCreated      : 12/7/2026 8:42:25 PM
Id               : 277
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-VmSwitch
Message          : vmswitch.sys build 26100.amd64.ge_release_svc_prod3, debug false, official true, Nov 11 2026 
                   01:11:42

TimeCreated      : 12/7/2026 8:42:25 PM
Id               : 219
LevelDisplayName : Warning
ProviderName     : Microsoft-Windows-Kernel-PnP
Message          : The driver \Driver\WUDFRd failed to load.
                   Device: ROOT\DISPLAY\0000
                   Status: 0xC0000365

TimeCreated      : 12/7/2026 8:42:25 PM
Id               : 172
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Kernel-Power
Message          : Connectivity state in standby: Disconnected, Reason: NIC compliance

TimeCreated      : 12/7/2026 8:42:25 PM
Id               : 41
LevelDisplayName : Critical
ProviderName     : Microsoft-Windows-Kernel-Power
Message          : The system has rebooted without cleanly shutting down first. This error could be caused if the 
                   system stopped responding, crashed, or lost power unexpectedly.

TimeCreated      : 12/7/2026 8:42:25 PM
Id               : 10118
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-DriverFrameworks-UserMode
Message          : UMDF reflector is unable to connect to service control manager (SCM). This is expected during boot, 
                   when SCM has not started yet. Will retry when it starts.

TimeCreated      : 12/7/2026 8:42:24 PM
Id               : 6
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-FilterManager
Message          : File System Filter 'npsvctrig' (10.0, ?2089?-?05?-?06T16:52:11.000000000Z) has successfully loaded 
                   and registered with Filter Manager.

TimeCreated      : 12/7/2026 8:42:24 PM
Id               : 7036
LevelDisplayName : Information
ProviderName     : VfpExt
Message          : The  service entered the Driver load complete state.

TimeCreated      : 12/7/2026 8:42:24 PM
Id               : 7036
LevelDisplayName : Information
ProviderName     : VfpExt
Message          : The  service entered the Driver load start state.

TimeCreated      : 12/7/2026 8:42:24 PM
Id               : 6
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-FilterManager
Message          : File System Filter 'UCPD' (10.0, ?1980?-?07?-?14T18:09:11.000000000Z) has successfully loaded and 
                   registered with Filter Manager.

TimeCreated      : 12/7/2026 8:42:24 PM
Id               : 6
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-FilterManager
Message          : File System Filter 'FileCrypt' (10.0, ?2023?-?02?-?01T16:02:10.000000000Z) has successfully loaded 
                   and registered with Filter Manager.

TimeCreated      : 12/7/2026 8:42:24 PM
Id               : 98
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Ntfs
Message          : Volume C: (\Device\HarddiskVolume3) is healthy.  No action is needed.

TimeCreated      : 12/7/2026 8:42:24 PM
Id               : 6
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-FilterManager
Message          : File System Filter 'WdFilter' (10.0, ?2097?-?12?-?24T22:10:10.000000000Z) has successfully loaded 
                   and registered with Filter Manager.

TimeCreated      : 12/7/2026 8:42:24 PM
Id               : 6
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-FilterManager
Message          : File System Filter 'Wof' (10.0, ?2060?-?08?-?28T12:54:47.000000000Z) has successfully loaded and 
                   registered with Filter Manager.

TimeCreated      : 12/7/2026 8:42:24 PM
Id               : 6
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-FilterManager
Message          : File System Filter 'FileInfo' (10.0, ?2093?-?04?-?01T19:29:43.000000000Z) has successfully loaded 
                   and registered with Filter Manager.

TimeCreated      : 12/7/2026 8:42:21 PM
Id               : 16
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-HAL
Message          : IOMMU fault reporting has been initialized.

TimeCreated      : 12/7/2026 8:42:21 PM
Id               : 20
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Kernel-General
Message          : The leap second configuration has been updated.
                   Reason: Leap second data initialized from registry during boot
                   Leap seconds enabled: true
                   New leap second count: 0
                   Old leap second count: 0

TimeCreated      : 12/7/2026 8:42:21 PM
Id               : 30
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Kernel-Boot
Message          : The firmware reported boot metrics.

TimeCreated      : 12/7/2026 8:42:21 PM
Id               : 3
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-IsolatedUserMode
Message          : Secure Kernel started with status STATUS_SUCCESS and flags 82976.

TimeCreated      : 12/7/2026 8:42:28 PM
Id               : 6013
LevelDisplayName : Information
ProviderName     : EventLog
Message          : The system uptime is 6 seconds.

TimeCreated      : 12/7/2026 8:42:28 PM
Id               : 6005
LevelDisplayName : Information
ProviderName     : EventLog
Message          : The Event log service was started.

TimeCreated      : 12/7/2026 8:42:28 PM
Id               : 6009
LevelDisplayName : Information
ProviderName     : EventLog
Message          : Microsoft (R) Windows (R) 10.00. 26300  Multiprocessor Free.

TimeCreated      : 12/7/2026 8:42:28 PM
Id               : 6008
LevelDisplayName : Error
ProviderName     : EventLog
Message          : The previous system shutdown at 8:27:47 PM on ?12/?7/?2026 was unexpected.

TimeCreated      : 12/7/2026 8:42:21 PM
Id               : 165
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-Hypervisor
Message          : Hypervisor configured mitigations for CVE-2019-11091, CVE-2018-12126, CVE-2018-12127, 
                   CVE-2018-12130 for virtual machines.
                   
                   Processor not affected: false
                   Processor family not affected: false
                   Processor supports microarchitectural buffer flush: false
                   Buffer flush needed: false
                   

TimeCreated      : 12/7/2026 8:42:21 PM
Id               : 156
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-Hypervisor
Message          : Hypervisor configured mitigations for CVE-2018-3646 for virtual machines.
                   
                   Processor not affected: false
                   Processor family not affected: false
                   Processor supports cache flush: false
                   HyperThreading enabled: true
                   Parent hypervisor applies mitigations: false
                   Mitigations disabled by bcdedit: false
                   Mitigations enabled: true
                   Cache flush needed: false
                   

TimeCreated      : 12/7/2026 8:42:21 PM
Id               : 129
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-Hypervisor
Message          : Hypervisor initialized I/O remapping.
                   
                   Hardware present: false
                   Hardware enabled: false
                   Policy: 0x0
                   Enabled features: 0x0
                   Internal information: 0x0
                   Problems: 0x0
                   Additional information: 0x0

TimeCreated      : 12/7/2026 8:42:21 PM
Id               : 2
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-Hypervisor
Message          : Hypervisor scheduler type is 0x4.

TimeCreated      : 12/7/2026 8:42:21 PM
Id               : 1
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Hyper-V-Hypervisor
Message          : Hypervisor successfully started.

TimeCreated      : 12/7/2026 8:42:21 PM
Id               : 27
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Kernel-Boot
Message          : The boot type was 0x0.

TimeCreated      : 12/7/2026 8:42:21 PM
Id               : 25
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Kernel-Boot
Message          : The boot menu policy was 0x1.

TimeCreated      : 12/7/2026 8:42:21 PM
Id               : 238
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Kernel-Boot
Message          : EFI time zone bias: 2047. Daylight flags: 0. Firmware time: ?2026?-?12?-?07T20:42:20.000000000Z.

TimeCreated      : 12/7/2026 8:42:21 PM
Id               : 20
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Kernel-Boot
Message          : The last shutdown's success status was false. The last boot's success status was true.

TimeCreated      : 12/7/2026 8:42:21 PM
Id               : 32
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Kernel-Boot
Message          : The bootmgr spent 0 ms waiting for user input.

TimeCreated      : 12/7/2026 8:42:21 PM
Id               : 18
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Kernel-Boot
Message          : There are 0x1 boot options on this system.

TimeCreated      : 12/7/2026 8:42:21 PM
Id               : 153
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Kernel-Boot
Message          : Virtualization-based security (policies: VBS Enabled,VSM Required,Boot Chain Signer Soft Enforced) 
                   is enabled due to VBS registry configuration.

TimeCreated      : 12/7/2026 8:42:21 PM
Id               : 25
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Kernel-General
Message          : The system time was initialized to ?2026?-?12?-?08T02:42:21.500000000Z. 
                   
                   Loader time: ?2026?-?12?-?08T02:42:20.000000000Z
                   Internal boot flags: 0x2
                   HAL RTC error code: 0x0
                   RTC time is in UTC: false
                   Soft boot: false
                   Success: true
                   Phase: 0

TimeCreated      : 12/7/2026 8:42:21 PM
Id               : 12
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-Kernel-General
Message          : The operating system started at system time ?2026?-?12?-?08T02:42:21.500000000Z.

TimeCreated      : 12/7/2026 8:36:32 PM
Id               : 1
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-IsolatedUserMode
Message          : Secure Trustlet \??\C:\WINDOWS\System32\NgcIso.exe Id 6 and Pid 9876 started with status 
                   STATUS_SUCCESS.

TimeCreated      : 12/7/2026 8:36:32 PM
Id               : 5
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-IsolatedUserMode
Message          : Secure Trustlet NULL Id 0 and Pid 0 started with status STATUS_SUCCESS.

TimeCreated      : 12/7/2026 8:14:32 PM
Id               : 2
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-IsolatedUserMode
Message          : Secure Trustlet Id 6 and Pid 4312 stopped with status STATUS_SUCCESS.

TimeCreated      : 12/7/2026 8:06:32 PM
Id               : 1
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-IsolatedUserMode
Message          : Secure Trustlet \??\C:\WINDOWS\System32\NgcIso.exe Id 6 and Pid 4312 started with status 
                   STATUS_SUCCESS.

TimeCreated      : 12/7/2026 8:06:32 PM
Id               : 5
LevelDisplayName : Information
ProviderName     : Microsoft-Windows-IsolatedUserMode
Message          : Secure Trustlet NULL Id 0 and Pid 0 started with status STATUS_SUCCESS.



```
