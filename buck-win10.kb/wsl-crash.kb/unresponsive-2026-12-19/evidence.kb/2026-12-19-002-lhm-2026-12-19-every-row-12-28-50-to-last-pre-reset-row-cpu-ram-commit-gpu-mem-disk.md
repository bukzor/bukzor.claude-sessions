---
captured: "2026-12-19"
method: ./2026-12-19-002-lhm-2026-12-19-every-row-12-28-50-to-last-pre-reset-row-cpu-ram-commit-gpu-mem-disk.sh
---

# LHM 2026-12-19 every row 12:28:50 to last pre-reset row (cpu, ram, commit, gpu mem, disk)

```sh
'bash' '-c' 'cd "/mnt/c/Users/worki/AppData/Local/Microsoft/WinGet/Packages/LibreHardwareMonitor.LibreHardwareMonitor_Microsoft.Winget.Source_8wekyb3d8bbwe"; tr -d "\r" < LibreHardwareMonitorLog-2026-12-19.csv | awk -F, "NR>2 { t=\$1; gsub(/\"/,\"\",t); split(t,a,\" \"); hms=a[2]; if (hms < \"12:28:50\" || hms > \"12:39:30\") next; for(i=1;i<=NF;i++) gsub(/\"/,\"\",\$i); printf \"%s cpu=%5.1f max=%5.1f pkg=%5.1fW tctl=%4.1f ram=%5.2f/%5.2fG commit=%5.2f/%5.2fG gpuload=%5.1f gpumem=%s/%s d3ddedic=%s fps=%.1f nvme=%5.1f%% r=%.0f w=%.0f\n\", hms,\$47,\$48,\$49,\$82,\$96,\$97,\$93,\$94,\$173,\$158,\$159,\$139,\$136,\$188,\$189,\$190 }"'
```

```
12:28:50 cpu=  0.3 max=  1.6 pkg= 14.6W tctl=39.2 ram= 6.20/ 9.74G commit=11.20/31.09G gpuload=  0.0 gpumem=718/5410 d3ddedic=718.914063 fps=0.0 nvme=  0.4% r=0 w=40736
12:28:51 cpu=  0.3 max=  3.1 pkg= 14.3W tctl=39.2 ram= 6.20/ 9.74G commit=11.20/31.09G gpuload=  0.0 gpumem=718/5410 d3ddedic=718.914063 fps=0.0 nvme=  0.1% r=0 w=8143
12:28:52 cpu=  0.6 max=  3.1 pkg= 14.4W tctl=39.2 ram= 6.19/ 9.74G commit=11.20/31.10G gpuload=  0.0 gpumem=718/5410 d3ddedic=718.914063 fps=0.0 nvme=  0.3% r=0 w=12226
12:28:53 cpu=  1.2 max=  4.7 pkg= 14.7W tctl=39.2 ram= 6.20/ 9.74G commit=11.21/31.09G gpuload=  0.0 gpumem=718/5410 d3ddedic=718.914063 fps=0.0 nvme=  1.2% r=0 w=403542
12:28:54 cpu=  1.9 max= 12.5 pkg= 18.2W tctl=39.5 ram= 6.19/ 9.74G commit=11.20/31.10G gpuload=  0.0 gpumem=718/5410 d3ddedic=718.914063 fps=0.0 nvme=  0.2% r=0 w=113880
12:28:55 cpu=  0.6 max=  3.0 pkg= 14.4W tctl=39.5 ram= 6.20/ 9.73G commit=11.20/31.10G gpuload=  0.0 gpumem=718/5410 d3ddedic=718.914063 fps=0.0 nvme=  0.2% r=0 w=113907
12:28:56 cpu=  0.5 max=  3.2 pkg= 14.4W tctl=39.5 ram= 6.20/ 9.73G commit=11.20/31.09G gpuload=  0.0 gpumem=718/5410 d3ddedic=718.914063 fps=0.0 nvme=  0.3% r=0 w=0
12:28:57 cpu=  0.8 max=  3.1 pkg= 14.6W tctl=39.5 ram= 6.20/ 9.73G commit=11.20/31.09G gpuload=  0.0 gpumem=718/5410 d3ddedic=718.914063 fps=0.0 nvme=  0.0% r=0 w=8136
12:28:58 cpu=  2.1 max= 14.1 pkg= 18.5W tctl=39.8 ram= 6.20/ 9.73G commit=11.21/31.09G gpuload=  0.0 gpumem=718/5410 d3ddedic=718.914063 fps=0.0 nvme=  0.2% r=0 w=20389
12:28:59 cpu=  1.0 max=  3.1 pkg= 15.4W tctl=39.6 ram= 6.20/ 9.73G commit=11.20/31.10G gpuload=  0.0 gpumem=718/5410 d3ddedic=718.914063 fps=0.0 nvme=  0.4% r=0 w=40919
12:29:00 cpu=  0.8 max=  3.1 pkg= 15.8W tctl=39.5 ram= 6.20/ 9.73G commit=11.21/31.09G gpuload=  0.0 gpumem=718/5410 d3ddedic=718.914063 fps=0.0 nvme=  1.6% r=0 w=24543
12:29:01 cpu=  0.8 max=  3.2 pkg= 14.6W tctl=39.5 ram= 6.20/ 9.73G commit=11.20/31.10G gpuload=  0.0 gpumem=718/5410 d3ddedic=718.914063 fps=0.0 nvme=  0.0% r=0 w=199901
12:29:02 cpu=  1.4 max=  4.7 pkg= 15.9W tctl=39.4 ram= 6.21/ 9.72G commit=11.23/31.07G gpuload=  0.0 gpumem=718/5410 d3ddedic=718.914063 fps=0.0 nvme=  0.4% r=0 w=36749
12:29:04 cpu= 21.9 max= 31.8 pkg= 19.8W tctl=39.9 ram= 6.38/ 9.56G commit=11.45/30.85G gpuload=  0.0 gpumem=828/5300 d3ddedic=828.8125 fps=0.0 nvme= 16.0% r=18720342 w=784750
12:29:04 cpu= 58.3 max= 81.5 pkg= 26.8W tctl=41.5 ram= 6.55/ 9.38G commit=11.62/30.67G gpuload=  2.0 gpumem=859/5269 d3ddedic=859.4922 fps=0.0 nvme= 29.9% r=19678230 w=1058043
12:29:05 cpu= 30.0 max= 57.1 pkg= 23.7W tctl=43.0 ram= 6.54/ 9.40G commit=11.59/30.71G gpuload=  8.0 gpumem=859/5269 d3ddedic=859.4922 fps=0.0 nvme=  0.9% r=237496 w=678289
12:29:06 cpu= 29.2 max= 56.2 pkg= 23.5W tctl=44.3 ram= 6.52/ 9.41G commit=11.57/30.73G gpuload=  0.0 gpumem=860/5268 d3ddedic=860.7422 fps=0.0 nvme=  2.0% r=1090278 w=850481
12:29:07 cpu= 12.5 max= 30.3 pkg= 21.8W tctl=43.9 ram= 6.51/ 9.43G commit=11.55/30.75G gpuload=  1.0 gpumem=860/5268 d3ddedic=860.7422 fps=0.0 nvme=  1.0% r=64504 w=693419
12:29:08 cpu=  5.2 max= 15.9 pkg= 20.6W tctl=42.6 ram= 6.50/ 9.43G commit=11.54/30.76G gpuload=  1.0 gpumem=782/5346 d3ddedic=782.226563 fps=0.0 nvme=  0.3% r=0 w=82711
12:29:09 cpu=  5.4 max= 10.8 pkg= 20.5W tctl=42.0 ram= 6.49/ 9.44G commit=11.52/30.78G gpuload=  0.0 gpumem=745/5383 d3ddedic=745.0781 fps=0.0 nvme=  1.0% r=864314 w=822574
12:29:10 cpu= 16.7 max= 46.9 pkg= 22.6W tctl=43.1 ram= 6.51/ 9.43G commit=11.54/30.76G gpuload=  0.0 gpumem=753/5375 d3ddedic=753.351563 fps=0.0 nvme=  2.9% r=1379036 w=509998
12:29:11 cpu= 28.9 max= 57.8 pkg= 23.5W tctl=44.3 ram= 6.59/ 9.34G commit=11.53/30.77G gpuload=  0.0 gpumem=753/5375 d3ddedic=753.351563 fps=0.0 nvme=  9.3% r=13733648 w=173378
12:29:12 cpu= 13.9 max= 30.2 pkg= 21.8W tctl=43.6 ram= 6.55/ 9.38G commit=11.42/30.88G gpuload=  0.0 gpumem=749/5379 d3ddedic=749.09375 fps=0.0 nvme=  3.3% r=4897864 w=973672
12:29:13 cpu= 24.1 max= 42.2 pkg= 22.7W tctl=43.6 ram= 6.78/ 9.15G commit=11.54/30.76G gpuload=  0.0 gpumem=740/5388 d3ddedic=740.8203 fps=0.0 nvme= 58.7% r=71622136 w=1902739
12:29:14 cpu= 12.0 max= 29.7 pkg= 21.8W tctl=43.8 ram= 6.86/ 9.07G commit=11.66/30.64G gpuload=  0.0 gpumem=740/5388 d3ddedic=740.8203 fps=0.0 nvme= 31.7% r=46978056 w=1312874
12:29:15 cpu= 16.6 max= 60.0 pkg= 22.3W tctl=44.0 ram= 7.03/ 8.90G commit=12.00/30.30G gpuload=  0.0 gpumem=817/5311 d3ddedic=817.023438 fps=3270348.2 nvme= 45.1% r=82013304 w=702920
12:29:16 cpu= 11.5 max= 30.2 pkg= 21.5W tctl=44.0 ram= 7.11/ 8.82G commit=12.03/30.27G gpuload=  2.0 gpumem=827/5301 d3ddedic=827.7031 fps=3278027.0 nvme= 69.5% r=95730424 w=576734
12:29:17 cpu= 37.4 max= 60.0 pkg= 24.8W tctl=45.0 ram= 7.73/ 8.20G commit=12.83/29.47G gpuload=  0.0 gpumem=989/5139 d3ddedic=989.53125 fps=52.3 nvme= 50.3% r=176118384 w=731707
12:29:18 cpu= 15.5 max= 66.7 pkg= 22.2W tctl=45.1 ram= 7.68/ 8.25G commit=13.14/29.16G gpuload= 25.0 gpumem=1202/4926 d3ddedic=1202.10938 fps=45.1 nvme=  8.0% r=14546626 w=1754212
12:29:19 cpu= 23.8 max= 47.0 pkg= 23.4W tctl=45.0 ram= 7.83/ 8.10G commit=13.94/28.36G gpuload= 19.0 gpumem=1987/4141 d3ddedic=1987.543 fps=27.2 nvme= 48.8% r=88403896 w=1237630
12:29:20 cpu= 32.2 max= 85.9 pkg= 24.6W tctl=45.0 ram= 7.85/ 8.08G commit=13.94/28.36G gpuload= 98.0 gpumem=2044/4084 d3ddedic=2044.01172 fps=110.2 nvme=  9.2% r=69726160 w=299166
12:29:21 cpu= 30.2 max= 79.4 pkg= 23.8W tctl=45.0 ram= 7.85/ 8.08G commit=13.92/28.38G gpuload= 98.0 gpumem=2044/4084 d3ddedic=2044.01172 fps=96.9 nvme=  0.9% r=1354429 w=157335
12:29:22 cpu= 34.9 max= 90.8 pkg= 24.9W tctl=45.3 ram= 7.90/ 8.03G commit=14.04/28.26G gpuload= 96.0 gpumem=2067/4061 d3ddedic=2067.17578 fps=109.6 nvme=  2.0% r=3499903 w=274938
12:29:23 cpu= 50.1 max= 81.2 pkg= 25.9W tctl=46.1 ram= 7.96/ 7.97G commit=14.09/28.21G gpuload=  0.0 gpumem=2055/4073 d3ddedic=2055.754 fps=82.2 nvme= 15.4% r=51263384 w=0
12:29:24 cpu= 28.1 max= 68.2 pkg= 23.6W tctl=46.3 ram= 8.17/ 7.77G commit=14.41/27.89G gpuload=  1.0 gpumem=2206/3922 d3ddedic=2206.05078 fps=18.1 nvme= 17.4% r=81219210 w=1274269
12:29:25 cpu= 39.7 max= 60.0 pkg= 24.9W tctl=46.3 ram= 8.43/ 7.51G commit=14.93/27.37G gpuload= 27.0 gpumem=2404/3724 d3ddedic=2404.85547 fps=12.6 nvme= 42.4% r=128624992 w=761893
12:30:52 cpu= 59.9 max= 81.2 pkg= 27.3W tctl=47.4 ram= 8.59/ 7.34G commit=15.18/27.12G gpuload= 83.0 gpumem=2932/3196 d3ddedic=2932.70313 fps=52.5 nvme=  0.2% r=6284306 w=351155
12:32:18 cpu= 27.4 max= 68.1 pkg= 23.0W tctl=50.0 ram= 8.62/ 7.31G commit=15.42/26.87G gpuload= 83.0 gpumem=2940/3188 d3ddedic=2940.293 fps=5.0 nvme=  0.6% r=486331 w=838970
12:33:53 cpu= 11.3 max= 39.7 pkg= 20.8W tctl=48.1 ram= 7.76/ 8.17G commit=14.32/27.98G gpuload= 83.0 gpumem=2961/3167 d3ddedic=2961.42188 fps=0.0 nvme=  0.7% r=4462258 w=329151
12:34:59 cpu= 12.3 max= 36.5 pkg= 21.4W tctl=51.9 ram= 7.22/ 8.71G commit=14.22/28.08G gpuload= 83.0 gpumem=2941/3187 d3ddedic=2941.91016 fps=52671.3 nvme=  0.5% r=95701 w=3138255
12:36:23 cpu= 15.5 max= 35.0 pkg= 22.0W tctl=50.8 ram= 6.93/ 9.01G commit=13.46/28.84G gpuload= 83.0 gpumem=759/5369 d3ddedic=759.667969 fps=0.0 nvme=  0.4% r=156690 w=138489
```
