---
captured: "2026-12-19"
method: ./2026-12-19-008-lhm-2026-12-19-row-intervals-over-2-s-and-last-3-rows-before-reset.sh
---

# LHM 2026-12-19 row intervals over 2 s, and last 3 rows before reset

```sh
'bash' '-c' 'cd "/mnt/c/Users/worki/AppData/Local/Microsoft/WinGet/Packages/LibreHardwareMonitor.LibreHardwareMonitor_Microsoft.Winget.Source_8wekyb3d8bbwe"; tr -d "\r" < LibreHardwareMonitorLog-2026-12-19.csv | awk -F, "NR>2 { t=\$1; gsub(/\"/,\"\",t); split(t,a,\" \"); split(a[2],h,\":\"); s=h[1]*3600+h[2]*60+h[3]; if (p!=\"\" && s-ps>2) printf \"gap %4ds  %s -> %s\n\", s-ps, p, a[2]; p=a[2]; ps=s }" | tail -25'
```

```
gap    3s  04:30:24 -> 04:30:27
gap    3s  10:07:29 -> 10:07:32
gap   87s  12:29:25 -> 12:30:52
gap   86s  12:30:52 -> 12:32:18
gap   95s  12:32:18 -> 12:33:53
gap   66s  12:33:53 -> 12:34:59
gap   84s  12:34:59 -> 12:36:23
gap  197s  12:36:23 -> 12:39:40
```
