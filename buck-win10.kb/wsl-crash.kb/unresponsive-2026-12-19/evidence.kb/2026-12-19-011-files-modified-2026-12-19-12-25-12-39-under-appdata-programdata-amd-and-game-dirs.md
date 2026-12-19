---
captured: "2026-12-19"
method: ./2026-12-19-011-files-modified-2026-12-19-12-25-12-39-under-appdata-programdata-amd-and-game-dirs.sh
---

# Files modified 2026-12-19 12:25-12:39 under AppData, ProgramData AMD, and game dirs

```sh
'bash' '-c' 'for d in /mnt/c/Users/worki/AppData/Local /mnt/c/Users/worki/AppData/LocalLow /mnt/c/Users/worki/AppData/Roaming /mnt/c/ProgramData/AMD "/mnt/c/Program Files (x86)/Steam/logs"; do find "$d" -xdev -type f -newermt "2026-12-19 12:25:00" ! -newermt "2026-12-19 12:39:00" -printf "%TT %s %p\n" 2>/dev/null; done | sort | grep -v -E "/(Microsoft/Edge|Google/Chrome)/.*(Cache|Code Cache)/" | head -80; echo ===; find /mnt/c/Users/worki/AppData /mnt/c/ProgramData "/mnt/c/Program Files (x86)/Steam/steamapps/common" -maxdepth 4 -iname "*abyssal*" 2>/dev/null'
```

Exited 1.

```
12:29:06.4046209000 28813 /mnt/c/Users/worki/AppData/Local/Google/Chrome/User Data/Default/Sessions/Apps_13442108295225146
12:29:06.4046209000 29836 /mnt/c/Users/worki/AppData/Local/Google/Chrome/User Data/Default/Sessions_Encrypted/Apps_13442108295227549
12:29:07.3541217000 3424819 /mnt/c/Users/worki/AppData/Roaming/discord/logs/discord-last-webrtc_0
12:29:13.7159472000 239 /mnt/c/Users/worki/AppData/Local/GCMC/Saved/Config/CrashReportClient/UECC-Windows-5618CAC747B9F21C346F629D031F1CCE/CrashReportClient.ini
12:29:14.9616051000 342 /mnt/c/Users/worki/AppData/LocalLow/Microsoft/CryptnetUrlCache/MetaData/57C8EDB95DF3F0AD4EE2DC2B8CFD4157
12:29:19.3649486000 379072 /mnt/c/Users/worki/AppData/Local/Microsoft/OneDrive/ListSync/Common/settings/Microsoft.LocalContent.db-wal
12:30:15.6161493000 192 /mnt/c/Users/worki/AppData/LocalLow/Microsoft/CryptnetUrlCache/MetaData/103621DE9CD5414CC2538780B4B75751
12:30:15.6977175000 192 /mnt/c/Users/worki/AppData/LocalLow/Microsoft/CryptnetUrlCache/MetaData/1B1495DD322A24490E2BF2FAABAE1C61
12:30:15.7786733000 192 /mnt/c/Users/worki/AppData/LocalLow/Microsoft/CryptnetUrlCache/MetaData/22D536C4B4AD2CEF7AC6B7789FD235E3
12:30:15.8395983000 174 /mnt/c/Users/worki/AppData/LocalLow/Microsoft/CryptnetUrlCache/MetaData/8B2B9A00839EED1DFDCCC3BFC2F5DF12
12:30:15.8674166000 170 /mnt/c/Users/worki/AppData/LocalLow/Microsoft/CryptnetUrlCache/MetaData/B46811C17859FFB409CF0E904A4AA8F8
12:30:15.9596975000 192 /mnt/c/Users/worki/AppData/LocalLow/Microsoft/CryptnetUrlCache/MetaData/F15827BEC5BABE89C21DCDAE77464BF1
12:30:15.9862287000 170 /mnt/c/Users/worki/AppData/LocalLow/Microsoft/CryptnetUrlCache/MetaData/05DDC6AA91765AACACDB0A5F96DF8199
12:30:16.0643709000 330 /mnt/c/Users/worki/AppData/LocalLow/Microsoft/CryptnetUrlCache/MetaData/77EC63BDA74BD0D0E0426DC8F8008506
12:34:21.1559397000 2325256 /mnt/c/Users/worki/AppData/Roaming/discord/Local Storage/leveldb/010952.ldb
12:34:21.1654485000 253765 /mnt/c/Users/worki/AppData/Roaming/discord/Local Storage/leveldb/010953.ldb
12:34:21.1684483000 31171 /mnt/c/Users/worki/AppData/Roaming/discord/Local Storage/leveldb/LOG.old
12:34:57.6223785000 60 /mnt/c/Users/worki/AppData/Local/GCMC/Saved/Console/CommandHistory.json
12:35:19.8383080000 9163 /mnt/c/Program Files (x86)/Steam/logs/gameoverlay_renderer.1.previous.txt
12:35:53.8492450000 397 /mnt/c/Users/worki/AppData/Local/Google/Chrome/User Data/Default/IndexedDB/https_docs.google.com_0.indexeddb.leveldb/LOG.old
12:36:02.8235398000 3212 /mnt/c/Program Files (x86)/Steam/logs/gameoverlay_renderer.previous.txt
12:36:04.1704666000 660 /mnt/c/Program Files (x86)/Steam/logs/gameoverlay_ui.previous.txt
12:36:05.2757605000 1048523 /mnt/c/Program Files (x86)/Steam/logs/cloud_log.previous.txt
12:36:31.7479580000 0 /mnt/c/Users/worki/AppData/Local/Temp/90de1299-4b38-44cf-95ae-04a0fc1654e2.tmp
12:37:52.4382586000 15893 /mnt/c/Users/worki/AppData/Local/Microsoft/Windows/TaskManager/settings.json
===
/mnt/c/Program Files (x86)/Steam/steamapps/common/Abyssal Lapidary
```
