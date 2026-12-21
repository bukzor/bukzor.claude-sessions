#!/bin/sh
# Method for 2026-12-21-007-kernel-whea-errors-archive-decoded-every-fatal-machine-check-since-2026-03-24.md -- re-runnable, and fair game to improve in place
# (unlike the capture, which is append-only).
'bash' '-c' $'crash-mca-decode < /mnt/c/Users/worki/AppData/Local/crash-recorder/whea-errors.jsonl | python3 -c "\nimport json, sys\nfor line in sys.stdin:\n    r = json.loads(line)\n    print(r[\\"time\\"][:19], \\"apic\\", r[\\"apic_id\\"], \\"bank\\", r[\\"bank\\"], r[\\"block\\"], \\"|\\", r[\\"extended_error\\"], \\"|\\", r[\\"status\\"], \\",\\".join(r[\\"flags\\"]))\n"'
