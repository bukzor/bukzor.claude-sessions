---
captured: "2026-12-18"
method: ./2026-12-18-015-steam-gameprocess-log-tail-deadlock-1422450-session-around-crash.sh
---

# Steam gameprocess_log tail (Deadlock 1422450 session around crash)

```sh
'bash' '-c' 'grep -a -n -e "2026-12-1[78]" "/mnt/c/Program Files (x86)/Steam/logs/gameprocess_log.txt" | tail -30 | tr -d "\r"'
```

```
32749:[2026-12-17 19:09:12] AppID 3797790 adding PID 22608 as a tracked process ""C:\Program Files (x86)\Steam\steamapps\common\Abyssal Lapidary\GCMC.exe""
32750:[2026-12-17 19:09:12] SSGL: InternalUpdateClientGame indicates change to games list
32751:[2026-12-17 19:09:12] AppID 3797790 adding PID 2984 as a tracked process ""C:\Program Files (x86)\Steam\steamapps\common\Abyssal Lapidary\GCMC\Binaries\Win64\GCMC-Win64-Shipping.exe" GCMC "
32752:[2026-12-17 19:09:13] SSGL: change [3797790] LCT 1016858464->0
32753:[2026-12-17 19:09:14] SSGL: InternalUpdateClientGame indicates change to games list
32754:[2026-12-17 22:53:13] AppID 3797790 no longer tracking PID 2984, exit code 0
32755:[2026-12-17 22:53:13] AppID 3797790 no longer tracking PID 22608, exit code 0
32756:[2026-12-17 22:53:13] Remove 3797790 from running list
32757:[2026-12-18 08:25:01] AppID 3797790 adding PID 18868 as a tracked process ""C:\Program Files (x86)\Steam\steamapps\common\Abyssal Lapidary\GCMC.exe""
32758:[2026-12-18 08:25:01] SSGL: InternalUpdateClientGame indicates change to games list
32759:[2026-12-18 08:25:01] AppID 3797790 adding PID 10844 as a tracked process ""C:\Program Files (x86)\Steam\steamapps\common\Abyssal Lapidary\GCMC\Binaries\Win64\GCMC-Win64-Shipping.exe" GCMC "
32760:[2026-12-18 08:25:02] SSGL: change [3797790] LCT 1016858464->0
32761:[2026-12-18 08:25:04] SSGL: InternalUpdateClientGame indicates change to games list
32764:[2026-12-18 12:13:07] Client version: 1797451042
32765:[2026-12-18 12:13:07] SSGL: UI mode (0->7)
```
