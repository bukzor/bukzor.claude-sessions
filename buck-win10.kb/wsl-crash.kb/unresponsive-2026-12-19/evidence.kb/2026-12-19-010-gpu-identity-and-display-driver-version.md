---
captured: "2026-12-19"
method: ./2026-12-19-010-gpu-identity-and-display-driver-version.sh
---

# GPU identity and display driver version

```sh
'powershell' '-Command' 'Get-CimInstance Win32_VideoController | Format-List Name,DriverVersion,DriverDate,AdapterRAM,VideoProcessor,PNPDeviceID | Out-String -Width 200'
```

```


Name           : Parsec Virtual Display Adapter
DriverVersion  : 0.45.0.0
DriverDate     : 1/24/2024 6:00:00 PM
AdapterRAM     : 
VideoProcessor : 
PNPDeviceID    : ROOT\DISPLAY\0000

Name           : AMD Radeon RX 5600 XT
DriverVersion  : 32.0.21043.5001
DriverDate     : 3/2/2026 6:00:00 PM
AdapterRAM     : 4293918720
VideoProcessor : AMD Radeon Graphics Processor (0x731F)
PNPDeviceID    : PCI\VEN_1002&DEV_731F&SUBSYS_57101682&REV_CA\6&36A91AF7&0&00000019




```
