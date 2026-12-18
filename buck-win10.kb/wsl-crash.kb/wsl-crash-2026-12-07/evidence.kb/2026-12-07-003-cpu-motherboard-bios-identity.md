---
captured: "2026-12-07"
method: ./2026-12-07-003-cpu-motherboard-bios-identity.sh
---

# CPU, motherboard, BIOS identity

```sh
'powershell' '-Command' 'Get-CimInstance Win32_Processor | Format-List Name,NumberOfCores,NumberOfLogicalProcessors,MaxClockSpeed,ProcessorId; Get-CimInstance Win32_BaseBoard | Format-List Manufacturer,Product,Version; Get-CimInstance Win32_BIOS | Format-List Manufacturer,SMBIOSBIOSVersion,ReleaseDate; Get-CimInstance Win32_PhysicalMemory | Format-Table Manufacturer,PartNumber,Capacity,Speed,ConfiguredClockSpeed'
```

```


Name                      : AMD Ryzen 5 3600 6-Core Processor              
NumberOfCores             : 6
NumberOfLogicalProcessors : 12
MaxClockSpeed             : 3593
ProcessorId               : 178BFBFF00870F10





Manufacturer : ASRock
Product      : B550AM Gaming
Version      :                       





Manufacturer      : American Megatrends Inc.
SMBIOSBIOSVersion : P1.40
ReleaseDate       : 1/8/2020 6:00:00 PM




Manufacturer      PartNumber             Capacity Speed ConfiguredClockSpeed
------------      ----------             -------- ----- --------------------
A-DATA Technology DDR4 3000            8589934592  3000                 3000
A-DATA Technology DDR4 3000            8589934592  3000                 3000


```
