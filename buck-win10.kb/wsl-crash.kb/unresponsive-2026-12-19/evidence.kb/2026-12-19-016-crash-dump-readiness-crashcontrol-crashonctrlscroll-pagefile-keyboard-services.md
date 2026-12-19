---
captured: "2026-12-19"
method: ./2026-12-19-016-crash-dump-readiness-crashcontrol-crashonctrlscroll-pagefile-keyboard-services.sh
---

# Crash-dump readiness: CrashControl, CrashOnCtrlScroll, pagefile, keyboard services

```sh
'powershell' '-Command' 'Get-ItemProperty HKLM:\SYSTEM\CurrentControlSet\Control\CrashControl | Format-List CrashDumpEnabled,DumpFile,AutoReboot,AlwaysKeepMemoryDump,FilterPages | Out-String; foreach ($s in "kbdhid","i8042prt","hyperkbd") { $p="HKLM:\SYSTEM\CurrentControlSet\Services\$s\Parameters"; "{0}: exists={1} {2}" -f $s,(Test-Path $p),((Get-ItemProperty $p -ErrorAction SilentlyContinue | Select-Object CrashOnCtrlScroll,Dump1Keys,Dump2Key | Out-String).Trim()) }; Get-CimInstance Win32_PageFileUsage | Format-List Name,AllocatedBaseSize | Out-String; (Get-CimInstance Win32_ComputerSystem).AutomaticManagedPagefile; Get-PnpDevice -Class Keyboard -PresentOnly | Format-Table FriendlyName,Service,Status -AutoSize | Out-String -Width 200'
```

```


CrashDumpEnabled : 3
DumpFile         : C:\WINDOWS\MEMORY.DMP
AutoReboot       : 1




kbdhid: exists=True CrashOnCtrlScroll Dump1Keys Dump2Key
----------------- --------- --------
i8042prt: exists=True CrashOnCtrlScroll Dump1Keys Dump2Key
----------------- --------- --------
hyperkbd: exists=False 


Name              : C:\pagefile.sys
AllocatedBaseSize : 27000




False

FriendlyName        Service Status
------------        ------- ------
HID Keyboard Device kbdhid  OK    
HID Keyboard Device kbdhid  OK    
HID Keyboard Device kbdhid  OK    
HID Keyboard Device kbdhid  OK    
HID Keyboard Device kbdhid  OK    



```
