---
captured: "2026-12-21"
method: ./2026-12-21-007-kernel-whea-errors-archive-decoded-every-fatal-machine-check-since-2026-03-24.sh
---

# Kernel-WHEA/Errors archive decoded: every fatal machine check since 2026-03-24

```sh
'bash' '-c' $'crash-mca-decode < /mnt/c/Users/worki/AppData/Local/crash-recorder/whea-errors.jsonl | python3 -c "\nimport json, sys\nfor line in sys.stdin:\n    r = json.loads(line)\n    print(r[\\"time\\"][:19], \\"apic\\", r[\\"apic_id\\"], \\"bank\\", r[\\"bank\\"], r[\\"block\\"], \\"|\\", r[\\"extended_error\\"], \\"|\\", r[\\"status\\"], \\",\\".join(r[\\"flags\\"]))\n"'
```

```
2026-03-24T15:52:26 apic 0 bank 3 decode_unit | Patch RAM sequencer parity error | 0xbaa0000000070118 val,uc,en,miscv,pcc,tcc,syndv
2026-03-24T15:52:26 apic 0 bank 22 nbio | SDP ErrEvent error | 0xbaa000000002010b val,uc,en,miscv,pcc,tcc,syndv
2026-04-08T17:54:08 apic 0 bank 3 decode_unit | Patch RAM sequencer parity error | 0xbaa0000000070118 val,uc,en,miscv,pcc,tcc,syndv
2026-04-08T17:54:08 apic 0 bank 22 nbio | SDP ErrEvent error | 0xbaa000000002010b val,uc,en,miscv,pcc,tcc,syndv
2026-04-26T04:52:47 apic 0 bank 22 nbio | SDP ErrEvent error | 0xbaa000000002010b val,uc,en,miscv,pcc,tcc,syndv
2026-04-26T04:52:47 apic 2 bank 5 execution_unit | Watchdog Timeout error | 0xbea0000000000108 val,uc,en,miscv,addrv,pcc,tcc,syndv
2026-04-26T04:52:47 apic 12 bank 5 execution_unit | Watchdog Timeout error | 0xbea0000000000108 val,uc,en,miscv,addrv,pcc,tcc,syndv
2026-05-11T01:42:13 apic 0 bank 22 nbio | SDP ErrEvent error | 0xbaa000000002010b val,uc,en,miscv,pcc,tcc,syndv
2026-05-11T01:42:13 apic 2 bank 5 execution_unit | Watchdog Timeout error | 0xbea0000000000108 val,uc,en,miscv,addrv,pcc,tcc,syndv
2026-05-11T01:42:13 apic 10 bank 5 execution_unit | Watchdog Timeout error | 0xbea0000000000108 val,uc,en,miscv,addrv,pcc,tcc,syndv
2026-05-16T08:30:06 apic 0 bank 3 decode_unit | Patch RAM sequencer parity error | 0xbaa0000000070118 val,uc,en,miscv,pcc,tcc,syndv
2026-05-16T08:30:06 apic 0 bank 22 nbio | SDP ErrEvent error | 0xbaa000000002010b val,uc,en,miscv,pcc,tcc,syndv
2026-05-20T10:14:25 apic 0 bank 22 nbio | SDP ErrEvent error | 0xbaa000000002010b val,uc,en,miscv,pcc,tcc,syndv
2026-05-20T10:14:25 apic 1 bank 3 decode_unit | Patch RAM sequencer parity error | 0xbaa0000000070118 val,uc,en,miscv,pcc,tcc,syndv
2026-05-22T10:15:00 apic 0 bank 3 decode_unit | Patch RAM sequencer parity error | 0xbaa0000000070118 val,uc,en,miscv,pcc,tcc,syndv
2026-05-22T10:15:00 apic 0 bank 22 nbio | SDP ErrEvent error | 0xbaa000000002010b val,uc,en,miscv,pcc,tcc,syndv
2026-07-06T23:35:31 apic 0 bank 3 decode_unit | Patch RAM sequencer parity error | 0xfaa0000000070118 val,overflow,uc,en,miscv,pcc,tcc,syndv
2026-07-06T23:35:31 apic 0 bank 22 nbio | SDP ErrEvent error | 0xbaa000000002010b val,uc,en,miscv,pcc,tcc,syndv
2026-07-24T19:15:26 apic 0 bank 22 nbio | SDP ErrEvent error | 0xbaa000000002010b val,uc,en,miscv,pcc,tcc,syndv
2026-07-24T19:15:26 apic 5 bank 5 execution_unit | Watchdog Timeout error | 0xbea0000000000108 val,uc,en,miscv,addrv,pcc,tcc,syndv
2026-07-24T19:15:26 apic 13 bank 5 execution_unit | Watchdog Timeout error | 0xbea0000000000108 val,uc,en,miscv,addrv,pcc,tcc,syndv
2026-08-01T17:11:32 apic 0 bank 3 decode_unit | Patch RAM sequencer parity error | 0xfaa0000000070118 val,overflow,uc,en,miscv,pcc,tcc,syndv
2026-08-01T17:11:32 apic 0 bank 22 nbio | SDP ErrEvent error | 0xbaa000000002010b val,uc,en,miscv,pcc,tcc,syndv
2026-09-13T10:23:55 apic 0 bank 22 nbio | SDP ErrEvent error | 0xbaa000000002010b val,uc,en,miscv,pcc,tcc,syndv
2026-09-13T10:23:55 apic 3 bank 5 execution_unit | Watchdog Timeout error | 0xbea0000000000108 val,uc,en,miscv,addrv,pcc,tcc,syndv
2026-09-13T10:23:55 apic 13 bank 5 execution_unit | Watchdog Timeout error | 0xbea0000000000108 val,uc,en,miscv,addrv,pcc,tcc,syndv
2026-09-29T16:19:57 apic 0 bank 3 decode_unit | Patch RAM sequencer parity error | 0xfaa0000000070118 val,overflow,uc,en,miscv,pcc,tcc,syndv
2026-09-29T16:19:57 apic 0 bank 22 nbio | SDP ErrEvent error | 0xbaa000000002010b val,uc,en,miscv,pcc,tcc,syndv
2026-10-05T16:08:20 apic 0 bank 22 nbio | SDP ErrEvent error | 0xbaa000000002010b val,uc,en,miscv,pcc,tcc,syndv
2026-10-05T16:08:20 apic 4 bank 5 execution_unit | Watchdog Timeout error | 0xbea0000000000108 val,uc,en,miscv,addrv,pcc,tcc,syndv
2026-10-05T16:08:20 apic 13 bank 5 execution_unit | Watchdog Timeout error | 0xbea0000000000108 val,uc,en,miscv,addrv,pcc,tcc,syndv
2026-10-27T20:14:47 apic 1 bank 5 execution_unit | Watchdog Timeout error | 0xbea0000000000108 val,uc,en,miscv,addrv,pcc,tcc,syndv
2026-10-27T20:14:47 apic 10 bank 5 execution_unit | Watchdog Timeout error | 0xbea0000000000108 val,uc,en,miscv,addrv,pcc,tcc,syndv
2026-12-07T20:42:24 apic 4 bank 5 execution_unit | Watchdog Timeout error | 0xbea0000000000108 val,uc,en,miscv,addrv,pcc,tcc,syndv
2026-12-18T12:12:47 apic 0 bank 5 execution_unit | Watchdog Timeout error | 0xbea0000000000108 val,uc,en,miscv,addrv,pcc,tcc,syndv
2026-12-18T12:12:47 apic 0 bank 22 nbio | SDP ErrEvent error | 0xbaa000000002010b val,uc,en,miscv,pcc,tcc,syndv
2026-12-18T12:12:47 apic 13 bank 5 execution_unit | Watchdog Timeout error | 0xbea0000000000108 val,uc,en,miscv,addrv,pcc,tcc,syndv
2026-12-21T01:30:04 apic 0 bank 22 nbio | SDP ErrEvent error | 0xbaa000000002010b val,uc,en,miscv,pcc,tcc,syndv
2026-12-21T01:30:04 apic 1 bank 5 execution_unit | Watchdog Timeout error | 0xbea0000000000108 val,uc,en,miscv,addrv,pcc,tcc,syndv
```
