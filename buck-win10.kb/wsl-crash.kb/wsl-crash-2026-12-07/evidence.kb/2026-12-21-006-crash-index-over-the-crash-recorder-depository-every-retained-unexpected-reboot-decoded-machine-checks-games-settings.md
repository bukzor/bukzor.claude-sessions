---
captured: "2026-12-21"
method: ./2026-12-21-006-crash-index-over-the-crash-recorder-depository-every-retained-unexpected-reboot-decoded-machine-checks-games-settings.sh
---

# crash-index over the crash-recorder depository: every retained unexpected reboot, decoded machine checks, games, settings

```sh
'bash' '-c' $'crash-index | python3 -c "\nimport json, sys\nfor line in sys.stdin:\n    r = json.loads(line)\n    kp = r[\\"kernel_power_41\\"] or {}\n    mca = \\" + \\".join(f\\"bank {m[\\"bank\\"]} {m[\\"block\\"]}@apic{m[\\"apic_id\\"]}: {m[\\"extended_error\\"]}\\" for m in r[\\"mca\\"]) or \\"no machine check\\"\n    games = sorted({g[\\"command\\"].split(chr(92))[-1] for g in r[\\"games\\"] or []})\n    print(r[\\"harvest\\"], \\"| power button:\\", kp.get(\\"PowerButtonTimestamp\\"), \\"|\\", mca, \\"|\\", \\",\\".join(games) or \\"no game\\")\n"'
```

```
2026-09-02T050135 | power button: 0 | no machine check | deadlock.exe
2026-09-13T102354 | power button: 0 | bank 22 nbio@apic0: SDP ErrEvent error + bank 5 execution_unit@apic3: Watchdog Timeout error + bank 5 execution_unit@apic13: Watchdog Timeout error | deadlock.exe
2026-09-29T161954 | power button: 0 | bank 3 decode_unit@apic0: Patch RAM sequencer parity error + bank 22 nbio@apic0: SDP ErrEvent error | no game
2026-10-05T160818 | power button: 0 | bank 22 nbio@apic0: SDP ErrEvent error + bank 5 execution_unit@apic4: Watchdog Timeout error + bank 5 execution_unit@apic13: Watchdog Timeout error | deadlock.exe
2026-10-08T225845 | power button: 0 | no machine check | deadlock.exe
2026-10-27T201444 | power button: 0 | bank 5 execution_unit@apic1: Watchdog Timeout error + bank 5 execution_unit@apic10: Watchdog Timeout error | deadlock.exe
2026-10-31T000427 | power button: 0 | no machine check | deadlock.exe
2026-11-01T075052 | power button: 134380146005120711 | no machine check | Risk of Rain 2.exe,UnityCrashHandler64.exe,bepinex_gui.exe
2026-11-18T192245 | power button: 134395249266431130 | no machine check | deadlock.exe
2026-11-24T100806 | power button: 134400099933746128 | no machine check | deadlock.exe
2026-12-07T204221 | power button: 0 | bank 5 execution_unit@apic4: Watchdog Timeout error | deadlock.exe
2026-12-18T121245 | power button: 0 | bank 5 execution_unit@apic0: Watchdog Timeout error + bank 22 nbio@apic0: SDP ErrEvent error + bank 5 execution_unit@apic13: Watchdog Timeout error | GCMC-Win64-Shipping.exe,GCMC.exe
2026-12-19T123859 | power button: 0 | no machine check | GCMC-Win64-Shipping.exe,GCMC.exe
2026-12-21T013002 | power button: 0 | bank 22 nbio@apic0: SDP ErrEvent error + bank 5 execution_unit@apic1: Watchdog Timeout error | GCMC-Win64-Shipping.exe,GCMC.exe
```
