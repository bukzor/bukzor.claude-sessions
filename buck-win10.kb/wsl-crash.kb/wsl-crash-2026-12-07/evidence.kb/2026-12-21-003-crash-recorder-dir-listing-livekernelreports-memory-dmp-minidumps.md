---
captured: "2026-12-21"
method: ./2026-12-21-003-crash-recorder-dir-listing-livekernelreports-memory-dmp-minidumps.sh
---

# crash-recorder dir listing, LiveKernelReports, MEMORY.DMP, minidumps

```sh
'bash' '-c' 'ls -la --time-style=full-iso /mnt/c/ProgramData/crash-recorder/ /mnt/c/Windows/LiveKernelReports/ /mnt/c/Windows/LiveKernelReports/* /mnt/c/Windows/Minidump/ 2>&1; ls -la --time-style=full-iso /mnt/c/Windows/MEMORY.DMP 2>&1'
```

Exited 2.

```
ls: cannot access '/mnt/c/Windows/LiveKernelReports/*': No such file or directory
/mnt/c/ProgramData/crash-recorder/:
total 1847112
dr-xr-xr-x 1 bukzor bukzor      4096 2026-12-21 01:30:15.428870400 -0600 .
drwxrwxrwx 1 bukzor bukzor      4096 2026-12-18 12:32:23.117945900 -0600 ..
-r-xr-xr-x 1 bukzor bukzor       697 2026-12-21 01:15:02.184637200 -0600 lhm-guard.log
-r-xr-xr-x 1 bukzor bukzor      3426 2026-12-19 17:28:14.630739000 -0600 lhm-guard.ps1
-r-xr-xr-x 1 bukzor bukzor 354091008 2026-12-20 21:12:40.904931600 -0600 perf_000010.blg
-r-xr-xr-x 1 bukzor bukzor 354091008 2026-12-20 22:12:41.242263000 -0600 perf_000011.blg
-r-xr-xr-x 1 bukzor bukzor 354091008 2026-12-20 23:12:41.591230400 -0600 perf_000012.blg
-r-xr-xr-x 1 bukzor bukzor 354091008 2026-12-21 00:12:43.029260400 -0600 perf_000013.blg
-r-xr-xr-x 1 bukzor bukzor 354091008 2026-12-21 01:12:43.374897400 -0600 perf_000014.blg
-r-xr-xr-x 1 bukzor bukzor  98828288 2026-12-21 01:12:43.685439100 -0600 perf_000015.blg
-r-xr-xr-x 1 bukzor bukzor  21364736 2026-12-21 01:34:25.410323000 -0600 perf_000016.blg
ls: cannot open directory '/mnt/c/Windows/LiveKernelReports/': Permission denied
ls: cannot open directory '/mnt/c/Windows/Minidump/': Permission denied
ls: cannot access '/mnt/c/Windows/MEMORY.DMP': No such file or directory
```
