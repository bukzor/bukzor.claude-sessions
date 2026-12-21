---
captured: "2026-12-21"
method: ./2026-12-21-002-steam-gameprocess-log-2026-12-20-21-tail-around-the-reset.sh
---

# Steam gameprocess log 2026-12-20/21 tail around the reset

```sh
'bash' '-c' 'grep -a -n -e "2026-12-2[01]" "/mnt/c/Program Files (x86)/Steam/logs/gameprocess_log.txt" | tail -30 | tr -d "\r"'
```

```
32839:[2026-12-20 14:17:51] AppID 3797790 adding PID 11360 as a tracked process ""C:\Program Files (x86)\Steam\steamapps\common\Abyssal Lapidary\GCMC.exe""
32840:[2026-12-20 14:17:51] SSGL: InternalUpdateClientGame indicates change to games list
32841:[2026-12-20 14:17:52] AppID 3797790 adding PID 8928 as a tracked process ""C:\Program Files (x86)\Steam\steamapps\common\Abyssal Lapidary\GCMC\Binaries\Win64\GCMC-Win64-Shipping.exe" GCMC "
32842:[2026-12-20 14:17:52] SSGL: change [3797790] LCT -1393096864->0
32843:[2026-12-20 14:17:53] SSGL: InternalUpdateClientGame indicates change to games list
32844:[2026-12-20 17:11:41] AppID 3797790 no longer tracking PID 8928, exit code 0
32845:[2026-12-20 17:11:41] AppID 3797790 no longer tracking PID 11360, exit code 0
32846:[2026-12-20 17:11:41] Remove 3797790 from running list
32847:[2026-12-20 19:30:05] AppID 3797790 adding PID 4404 as a tracked process ""C:\Program Files (x86)\Steam\steamapps\common\Abyssal Lapidary\GCMC.exe""
32848:[2026-12-20 19:30:05] SSGL: InternalUpdateClientGame indicates change to games list
32849:[2026-12-20 19:30:05] AppID 3797790 adding PID 12340 as a tracked process ""C:\Program Files (x86)\Steam\steamapps\common\Abyssal Lapidary\GCMC\Binaries\Win64\GCMC-Win64-Shipping.exe" GCMC "
32850:[2026-12-20 19:30:06] SSGL: change [3797790] LCT -1393096864->0
32851:[2026-12-20 19:30:06] SSGL: InternalUpdateClientGame indicates change to games list
32854:[2026-12-21 01:30:34] Client version: 1797451042
32855:[2026-12-21 01:30:34] SSGL: UI mode (0->7)
```
