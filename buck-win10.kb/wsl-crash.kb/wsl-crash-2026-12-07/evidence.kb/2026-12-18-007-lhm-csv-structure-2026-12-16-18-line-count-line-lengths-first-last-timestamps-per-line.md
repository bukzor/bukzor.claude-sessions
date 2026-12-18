---
captured: "2026-12-18"
method: ./2026-12-18-007-lhm-csv-structure-2026-12-16-18-line-count-line-lengths-first-last-timestamps-per-line.sh
---

# LHM CSV structure 2026-12-16..18: line count, line lengths, first/last timestamps per line

```sh
'bash' '-c' 'cd "/mnt/c/Users/worki/AppData/Local/Microsoft/WinGet/Packages/LibreHardwareMonitor.LibreHardwareMonitor_Microsoft.Winget.Source_8wekyb3d8bbwe"; for f in LibreHardwareMonitorLog-2026-12-1[5678].csv; do echo "== $f bytes=$(wc -c <"$f") LF=$(tr -cd "\n" <"$f" | wc -c) CR=$(tr -cd "\r" <"$f" | wc -c)"; tr "\r" "\n" <"$f" | grep -v "^$" | awk -F, "{n=NF; printf \"line %d: len=%d fields=%d f1=[%s] f2=[%s] f3=[%s] last=[%s]\n\", NR, length(\$0), n, substr(\$1,1,40), substr(\$2,1,40), substr(\$3,1,40), substr(\$n,1,40)}" | sed -n "1,4p;\$p"; done'
```

```
== LibreHardwareMonitorLog-2026-12-15.csv bytes=10177458 LF=8625 CR=8625
line 1: len=5731 fields=229 f1=[] f2=[/lpc/nct6796dr/0/control/0] f3=[/lpc/nct6796dr/0/control/1] last=[/nic/%7B4F991BA6-51EA-4FFC-9480-A11B16BA]
line 2: len=4089 fields=229 f1=[Time] f2=["Fan #1"] f3=["Fan #2"] last=["Network Utilization"]
line 3: len=1212 fields=229 f1=[12/15/2026 00:00:07] f2=[60] f3=[60] last=[0]
line 4: len=1180 fields=229 f1=[12/15/2026 00:00:17] f2=[60] f3=[60] last=[0]
line 8625: len=1150 fields=229 f1=[12/15/2026 23:59:53] f2=[60] f3=[60] last=[0]
== LibreHardwareMonitorLog-2026-12-16.csv bytes=9830834 LF=8028 CR=8028
line 1: len=5731 fields=229 f1=[] f2=[/lpc/nct6796dr/0/control/0] f3=[/lpc/nct6796dr/0/control/1] last=[/nic/%7B4F991BA6-51EA-4FFC-9480-A11B16BA]
line 2: len=4089 fields=229 f1=[Time] f2=["Fan #1"] f3=["Fan #2"] last=["Network Utilization"]
line 3: len=1157 fields=229 f1=[12/16/2026 00:00:03] f2=[60] f3=[60] last=[0]
line 4: len=1213 fields=229 f1=[12/16/2026 00:00:13] f2=[60] f3=[60] last=[0]
line 8028: len=1335 fields=229 f1=[12/16/2026 22:23:48] f2=[60] f3=[65.8823547] last=[0]
== LibreHardwareMonitorLog-2026-12-17.csv bytes=28026 LF=0 CR=0
line 1: len=28026 fields=1404 f1=[] f2=[Time] f3=[12/17/2026 18:59:30] last=[]
line 1: len=28026 fields=1404 f1=[] f2=[Time] f3=[12/17/2026 18:59:30] last=[]
== LibreHardwareMonitorLog-2026-12-18.csv bytes=66074 LF=28 CR=28
line 1: len=28650 fields=2731 f1=[] f2=[Time] f3=[12/18/2026 08:24:06] last=[]
line 2: len=1384 fields=1366 f1=[12/18/2026 12:13:42] f2=[] f3=[] last=[]
line 3: len=1384 fields=1366 f1=[12/18/2026 12:13:53] f2=[] f3=[] last=[]
line 4: len=1384 fields=1366 f1=[12/18/2026 12:14:03] f2=[] f3=[] last=[]
line 28: len=1384 fields=1366 f1=[12/18/2026 12:18:04] f2=[] f3=[] last=[]
```
