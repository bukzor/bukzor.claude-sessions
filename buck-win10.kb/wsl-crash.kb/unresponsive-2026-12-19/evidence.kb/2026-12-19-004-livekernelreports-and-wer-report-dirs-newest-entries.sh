#!/bin/sh
# Method for 2026-12-19-004-livekernelreports-and-wer-report-dirs-newest-entries.md -- re-runnable, and fair game to improve in place
# (unlike the capture, which is append-only).
'bash' '-c' 'ls -la --time-style=+%F_%T /mnt/c/Windows/LiveKernelReports /mnt/c/Windows/LiveKernelReports/* 2>&1 | tail -40; echo ===; ls -lt --time-style=+%F_%T /mnt/c/ProgramData/Microsoft/Windows/WER/ReportArchive /mnt/c/ProgramData/Microsoft/Windows/WER/ReportQueue 2>&1 | head -30'
