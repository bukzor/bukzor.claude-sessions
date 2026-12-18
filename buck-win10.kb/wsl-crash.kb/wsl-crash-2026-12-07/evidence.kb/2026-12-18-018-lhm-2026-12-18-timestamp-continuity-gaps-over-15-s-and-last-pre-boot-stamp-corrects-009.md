---
captured: "2026-12-18"
method: ./2026-12-18-018-lhm-2026-12-18-timestamp-continuity-gaps-over-15-s-and-last-pre-boot-stamp-corrects-009.sh
---

# LHM 2026-12-18 timestamp continuity: gaps over 15 s, and last pre-boot stamp (corrects 009)

```sh
'python3' '-I' '-c' $'\nimport re,sys,datetime as d\nb=open("/mnt/c/Users/worki/AppData/Local/Microsoft/WinGet/Packages/LibreHardwareMonitor.LibreHardwareMonitor_Microsoft.Winget.Source_8wekyb3d8bbwe/LibreHardwareMonitorLog-2026-12-18.csv","rb").read().decode()\nts=[d.datetime.strptime(m,"%m/%d/%Y %H:%M:%S") for m in re.findall(r"\\d\\d/\\d\\d/\\d{4} \\d\\d:\\d\\d:\\d\\d",b)]\nprint("count",len(ts),"first",ts[0],"last",ts[-1])\nfor a,c in zip(ts,ts[1:]):\n  if (c-a).total_seconds()>15 or c<a: print("gap",a,"->",c,(c-a).total_seconds(),"s")\nboot=d.datetime(2026,12,18,12,12,45); print("last before boot:",max(t for t in ts if t<boot))'
```

```
count 1450 first 2026-12-18 08:24:06 last 2026-12-18 12:27:57
gap 2026-12-18 12:12:07 -> 2026-12-18 12:13:32 85.0 s
last before boot: 2026-12-18 12:12:07
```
