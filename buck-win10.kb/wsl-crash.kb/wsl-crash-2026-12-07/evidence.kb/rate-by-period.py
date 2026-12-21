"""Fatal-MCE resets per awake hour, per settings period, from the crash-recorder archives.

Usage: python3 rate-by-period.py  (reads crash-exposure and crash-mca-decode output)
"""

import json
import subprocess
from datetime import datetime

ROOT = "/mnt/c/Users/worki/AppData/Local/crash-recorder"
# Boost-off change: remediations.kb/boost-off-test.md (2026-12-08 21:55 CST)
PERIODS = [
    ("boost on (Aggressive)", datetime.fromisoformat("2026-08-09T00:00:00-05:00"), datetime.fromisoformat("2026-12-08T21:55:00-06:00")),
    ("boost off", datetime.fromisoformat("2026-12-08T21:55:00-06:00"), datetime.fromisoformat("2099-01-01T00:00:00-06:00")),
]


def run(*argv: str) -> list[dict]:
    return [json.loads(line) for line in subprocess.run(argv, capture_output=True, text=True, check=True).stdout.splitlines()]


intervals = run("crash-exposure")
with open(f"{ROOT}/whea-errors.jsonl", encoding="utf-8") as f:
    mca = [json.loads(line) for line in subprocess.run(["crash-mca-decode"], stdin=f, capture_output=True, text=True, check=True).stdout.splitlines()]
resets = sorted({datetime.fromisoformat(r["time"]).replace(microsecond=0) for r in mca})
for name, start, end in PERIODS:
    hours = 0.0
    for i in intervals:
        a, b = max(datetime.fromisoformat(i["start"]), start), min(datetime.fromisoformat(i["end"]), end)
        hours += max((b - a).total_seconds(), 0) / 3600
    n = sum(start <= t < end for t in resets)
    print(f"{name}: {n} fatal MCE resets in {hours:.0f} awake h = 1 per {hours / n if n else float('inf'):.0f} h")
