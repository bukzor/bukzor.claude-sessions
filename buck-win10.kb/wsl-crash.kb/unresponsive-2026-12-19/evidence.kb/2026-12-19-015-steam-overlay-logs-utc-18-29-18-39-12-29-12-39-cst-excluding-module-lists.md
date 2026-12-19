---
captured: "2026-12-19"
method: ./2026-12-19-015-steam-overlay-logs-utc-18-29-18-39-12-29-12-39-cst-excluding-module-lists.sh
---

# Steam overlay logs, UTC 18:29-18:39 (= 12:29-12:39 CST), excluding module lists

```sh
'bash' '-c' $'cd "/mnt/c/Program Files (x86)/Steam/logs"; for f in gameoverlay_renderer.1.previous.txt gameoverlay_renderer.previous.txt gameoverlay_ui.previous.txt; do echo "===== $f"; tr -d "\\r" < $f | grep -a -E "Dec 19 18:(29|3[0-9])" | grep -v -E " - [0-9]+: .*dll|XInput Hooked|Audio client mix|\t" | cut -c1-200; done'
```

```
===== gameoverlay_renderer.1.previous.txt
Sat Dec 19 18:29:12 2026 UTC - Log slot 1, pid 13356, parent pid 408 GCMC.exe (log slot 0)
Sat Dec 19 18:29:12 2026 UTC - Current process: GCMC-Win64-Shipping.exe
Sat Dec 19 18:29:12 2026 UTC - Module file name: C:\Program Files (x86)\Steam\gameoverlayrenderer64.dll
Sat Dec 19 18:29:12 2026 UTC - Process ID: 13356
Sat Dec 19 18:29:12 2026 UTC - GameID = 3797790, OverlayGameID = 3797790
Sat Dec 19 18:29:12 2026 UTC - Failed creating CEF paint event: 2
Sat Dec 19 18:29:12 2026 UTC - System page size: 4096
Sat Dec 19 18:29:12 2026 UTC - Hooking SetCursorPos, GetCursorPos, ShowCursor, SetCursor, and GetCursor
Sat Dec 19 18:29:12 2026 UTC - Game is using dxgi (dx10/dx11), preparing to hook.
Sat Dec 19 18:29:12 2026 UTC - Game is using opengl32.dll... hooking.
Sat Dec 19 18:29:12 2026 UTC - Game is using opengl32.dll... hooking.
Sat Dec 19 18:29:12 2026 UTC - Modules at GameOverlayRenderer.dll attach
Sat Dec 19 18:29:12 2026 UTC - 01: GCMC-Win64-Shipping.exe - (00007FF7370B0000 to 00007FF742303000)
Sat Dec 19 18:29:12 2026 UTC - 03: KERNEL32.DLL - (00007FFBE0010000 to 00007FFBE00DB000)
Sat Dec 19 18:29:12 2026 UTC - 23: ResampleDmo.DLL - (00007FFB70900000 to 00007FFB709B6000)
Sat Dec 19 18:29:12 2026 UTC - 30: IPHLPAPI.DLL - (00007FFBDBEB0000 to 00007FFBDBEE3000)
Sat Dec 19 18:29:12 2026 UTC - 34: UIAutomationCore.DLL - (00007FFBBB4D0000 to 00007FFBBB8F0000)
Sat Dec 19 18:29:12 2026 UTC - 49: PSAPI.DLL - (00007FFBDF4F0000 to 00007FFBDF4F8000)
Sat Dec 19 18:29:12 2026 UTC - ----------------------------
Sat Dec 19 18:29:13 2026 UTC - hookCreateDXGIFactory1 called
Sat Dec 19 18:29:13 2026 UTC - Hooking vtable for factory
Sat Dec 19 18:29:13 2026 UTC - DXGIFactory2_CreateSwapChain already hooked via IDXGIFactory or IDXGIFactory1
Sat Dec 19 18:29:13 2026 UTC - hookCreateDXGIFactory1 called
Sat Dec 19 18:29:13 2026 UTC - Hooking vtable for factory
Sat Dec 19 18:29:13 2026 UTC - DXGIFactory2_CreateSwapChain already hooked via IDXGIFactory or IDXGIFactory1
Sat Dec 19 18:29:14 2026 UTC - Game is using nvidia DLSS sl.interposer.dll, hooking
Sat Dec 19 18:29:14 2026 UTC - hookCreateDXGIFactory called
Sat Dec 19 18:29:14 2026 UTC - Hooking vtable for factory
Sat Dec 19 18:29:14 2026 UTC - DXGIFactory_CreateSwapChain already hooked via IDXGIFactory1 or IDXGIFactory2
Sat Dec 19 18:29:14 2026 UTC - DXGIFactory2_CreateSwapChain already hooked via IDXGIFactory or IDXGIFactory1
Sat Dec 19 18:29:15 2026 UTC - Game is using nvidia DLSS sl.dlss_g.dll, hooking
Sat Dec 19 18:29:15 2026 UTC - Found a hooked function in now unloaded module, removing from map.
Sat Dec 19 18:29:15 2026 UTC - IWrapDXGIFactory2::IDXGIFactory2_CreateSwapChainForHWND called
Sat Dec 19 18:29:15 2026 UTC - Hooking vtable for swap chain
Sat Dec 19 18:29:15 2026 UTC - Hooking vtable for swap chain1
Sat Dec 19 18:29:15 2026 UTC - Hooking vtable for swap chain3
Sat Dec 19 18:29:15 2026 UTC - Trying to detour d3d11 device
Sat Dec 19 18:29:15 2026 UTC - Hooking vtable for device
Sat Dec 19 18:29:15 2026 UTC - Tracking new device: 2c601bd0
Sat Dec 19 18:29:15 2026 UTC - Tracking new swap chain: 3d104970 (with device: 2c601bd0)
Sat Dec 19 18:29:15 2026 UTC - Creating D3D11 renderer
Sat Dec 19 18:29:15 2026 UTC - Initializing Audio...
Sat Dec 19 18:29:15 2026 UTC - Trying to setup input hook...
Sat Dec 19 18:29:15 2026 UTC - Set input hook...
Sat Dec 19 18:29:15 2026 UTC - ValveGetScreenSize( 2560, 1440 )
Sat Dec 19 18:29:15 2026 UTC - ValveGetOutputBounds( 0, 0, 2560, 1440)
Sat Dec 19 18:29:16 2026 UTC - IAudioClient_Initialize - SUCCEEDED
Sat Dec 19 18:29:16 2026 UTC - Audio client initialized: 0x000001F93D2C6D58
Sat Dec 19 18:29:16 2026 UTC - Device:
Sat Dec 19 18:29:16 2026 UTC - Audio hooked
Sat Dec 19 18:29:16 2026 UTC - Audio client started: 0x000001F93D2C6D58, 1
Sat Dec 19 18:31:22 2026 UTC - Disabling overlay for 2 seconds (11 seconds since last frame from ui process was seen)
Sat Dec 19 18:34:57 2026 UTC - Releasing all resources for device: 000001F92C601BD0
Sat Dec 19 18:34:57 2026 UTC - Detaching input hook...
Sat Dec 19 18:35:19 2026 UTC - GameOverlayRenderer.dll detaching
===== gameoverlay_renderer.previous.txt
Sat Dec 19 18:29:12 2026 UTC - Log slot 0, pid 408, parent pid 8432 steam.exe (no log)
Sat Dec 19 18:29:12 2026 UTC - Current process: GCMC.exe
Sat Dec 19 18:29:12 2026 UTC - Module file name: C:\Program Files (x86)\Steam\gameoverlayrenderer64.dll
Sat Dec 19 18:29:12 2026 UTC - Process ID: 408
Sat Dec 19 18:29:12 2026 UTC - GameID = 3797790, OverlayGameID = 3797790
Sat Dec 19 18:29:12 2026 UTC - Failed creating CEF paint event: 2
Sat Dec 19 18:29:12 2026 UTC - System page size: 4096
Sat Dec 19 18:29:12 2026 UTC - Hooking SetCursorPos, GetCursorPos, ShowCursor, SetCursor, and GetCursor
Sat Dec 19 18:29:12 2026 UTC - Modules at GameOverlayRenderer.dll attach
Sat Dec 19 18:29:12 2026 UTC - 01: GCMC.exe - (00007FF72F320000 to 00007FF72F36D000)
Sat Dec 19 18:29:12 2026 UTC - 03: KERNEL32.DLL - (00007FFBE0010000 to 00007FFBE00DB000)
Sat Dec 19 18:29:12 2026 UTC - 18: IMM32.DLL - (00007FFBE0C20000 to 00007FFBE0C51000)
Sat Dec 19 18:29:12 2026 UTC - 23: PSAPI.DLL - (00007FFBDF4F0000 to 00007FFBDF4F8000)
Sat Dec 19 18:29:12 2026 UTC - ----------------------------
Sat Dec 19 18:29:12 2026 UTC - Injecting to a child process "C:\Program Files (x86)\Steam\steamapps\common\Abyssal Lapidary\GCMC\Binaries\Win64\GCMC-Win64-Shipping.exe" GCMC ...
Sat Dec 19 18:36:02 2026 UTC - GameOverlayRenderer.dll detaching
===== gameoverlay_ui.previous.txt
Sat Dec 19 18:36:00 2026 UTC - GameOverlay process started: pid: 10980
Sat Dec 19 18:36:00 2026 UTC - GameOverlay process connecting to: pid: 13356
Sat Dec 19 18:36:00 2026 UTC - BuildID: 1797451042
Sat Dec 19 18:36:00 2026 UTC - Steam Path: C:\Program Files (x86)\Steam
Sat Dec 19 18:36:00 2026 UTC - Got gameid on commandline: 3797790
Sat Dec 19 18:36:00 2026 UTC - Composited layer 2: drawn by the game, from draw commands
Sat Dec 19 18:36:01 2026 UTC - Composited layers: DWM composes at up to 60 Hz (capped at 120)
Sat Dec 19 18:36:04 2026 UTC - Detected possibly crashed/killed game, exiting
Sat Dec 19 18:36:04 2026 UTC - Shutting down overlay
```
