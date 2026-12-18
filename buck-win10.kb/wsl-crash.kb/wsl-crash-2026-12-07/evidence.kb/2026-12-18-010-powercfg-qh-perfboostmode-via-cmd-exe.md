---
captured: "2026-12-18"
method: ./2026-12-18-010-powercfg-qh-perfboostmode-via-cmd-exe.sh
---

# powercfg /qh PERFBOOSTMODE via cmd.exe

```sh
'bash' '-c' 'cmd.exe /c "powercfg /qh SCHEME_CURRENT SUB_PROCESSOR PERFBOOSTMODE" </dev/null | tr -d "\r"'
```

```
'\\wsl.localhost\Alpine\home\bukzor\.claude\sessions.kb\buck-win10.kb\wsl-crash.kb\wsl-crash-2026-12-07'
CMD.EXE was started with the above path as the current directory.
UNC paths are not supported.  Defaulting to Windows directory.
Power Scheme GUID: 9897998c-92de-4669-853f-b7cd3ecb2790  (AMD RyzenT Balanced)
  Subgroup GUID: 54533251-82be-4824-96c1-47b60b740d00  (Processor power management)
    GUID Alias: SUB_PROCESSOR
    Power Setting GUID: be337238-0d82-4146-a960-4f3749d470c7  (Processor performance boost mode)
      GUID Alias: PERFBOOSTMODE
      Possible Setting Index: 000
      Possible Setting Friendly Name: Disabled
      Possible Setting Index: 001
      Possible Setting Friendly Name: Enabled
      Possible Setting Index: 002
      Possible Setting Friendly Name: Aggressive
      Possible Setting Index: 003
      Possible Setting Friendly Name: Efficient Enabled
      Possible Setting Index: 004
      Possible Setting Friendly Name: Efficient Aggressive
      Possible Setting Index: 005
      Possible Setting Friendly Name: Aggressive At Guaranteed
      Possible Setting Index: 006
      Possible Setting Friendly Name: Efficient Aggressive At Guaranteed
    Current AC Power Setting Index: 0x00000000
    Current DC Power Setting Index: 0x00000000

```
