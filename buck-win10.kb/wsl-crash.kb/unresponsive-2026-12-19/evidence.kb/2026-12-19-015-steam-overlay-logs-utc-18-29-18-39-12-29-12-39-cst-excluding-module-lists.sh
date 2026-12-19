#!/bin/sh
# Method for 2026-12-19-015-steam-overlay-logs-utc-18-29-18-39-12-29-12-39-cst-excluding-module-lists.md -- re-runnable, and fair game to improve in place
# (unlike the capture, which is append-only).
'bash' '-c' $'cd "/mnt/c/Program Files (x86)/Steam/logs"; for f in gameoverlay_renderer.1.previous.txt gameoverlay_renderer.previous.txt gameoverlay_ui.previous.txt; do echo "===== $f"; tr -d "\\r" < $f | grep -a -E "Dec 19 18:(29|3[0-9])" | grep -v -E " - [0-9]+: .*dll|XInput Hooked|Audio client mix|\t" | cut -c1-200; done'
