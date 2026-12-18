#!/bin/sh
# Method for 2026-12-18-010-powercfg-qh-perfboostmode-via-cmd-exe.md -- re-runnable, and fair game to improve in place
# (unlike the capture, which is append-only).
'bash' '-c' 'cmd.exe /c "powercfg /qh SCHEME_CURRENT SUB_PROCESSOR PERFBOOSTMODE" </dev/null | tr -d "\r"'
