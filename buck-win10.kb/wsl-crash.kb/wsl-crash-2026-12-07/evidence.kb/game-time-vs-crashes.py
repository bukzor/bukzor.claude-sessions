"""Share of awake time with a Steam game running, against the share of unexpected stops that came in-game.

Usage: python3 game-time-vs-crashes.py
Awake intervals: crash-exposure. Game time: Steam's gameprocess_log.txt, a game
counted as running from a tracked PID's "adding" line to its "no longer
tracking" line, and cut at the end of each awake interval (a reset drops PIDs
without a removal line).
"""

import json
import re
import subprocess
from datetime import datetime
from zoneinfo import ZoneInfo

LOG = "/mnt/c/Program Files (x86)/Steam/logs/gameprocess_log.txt"
TZ = ZoneInfo("America/Chicago")
ADD = re.compile(r"^\[([^]]+)\] AppID (\d+) adding PID (\d+) ")
DROP = re.compile(r"^\[([^]]+)\] AppID \d+ no longer tracking PID (\d+)")

intervals = [json.loads(l) for l in subprocess.run(["crash-exposure"], capture_output=True, text=True, check=True).stdout.splitlines()]
spans = [(datetime.fromisoformat(i["start"]), datetime.fromisoformat(i["end"]), i["end_kind"]) for i in intervals]
first = spans[0][0]

events = []  # (time, +1/-1, pid)
for line in open(LOG, encoding="utf-8", errors="replace"):
    if m := ADD.match(line):
        events.append((datetime.strptime(m[1], "%Y-%m-%d %H:%M:%S").replace(tzinfo=TZ), 1, m[3]))
    elif m := DROP.match(line):
        events.append((datetime.strptime(m[1], "%Y-%m-%d %H:%M:%S").replace(tzinfo=TZ), -1, m[2]))
events.sort()

awake_h = game_h = 0.0
crashes = in_game = 0
for start, end, kind in spans:
    awake_h += (end - start).total_seconds() / 3600
    pids: set[str] = set()
    since = None
    for t, delta, pid in events:
        if not start <= t < end:
            continue
        before = bool(pids)
        pids.add(pid) if delta > 0 else pids.discard(pid)
        if not before and pids:
            since = t
        elif before and not pids and since:
            game_h += (t - since).total_seconds() / 3600
            since = None
    if pids and since:
        game_h += (end - since).total_seconds() / 3600
    if kind == "crash":
        crashes += 1
        in_game += bool(pids)
print(f"since {first:%Y-%m-%d}: awake {awake_h:.0f} h, a game running {game_h:.0f} h ({game_h / awake_h:.0%} of awake time)")
print(f"unexpected stops: {crashes}, with a game running at the stop: {in_game}")
p = game_h / awake_h
from math import comb
tail = sum(comb(crashes, k) * p**k * (1 - p) ** (crashes - k) for k in range(in_game, crashes + 1))
print(f"chance of >= {in_game} of {crashes} in-game if stops ignored games: {tail:.2g}")
