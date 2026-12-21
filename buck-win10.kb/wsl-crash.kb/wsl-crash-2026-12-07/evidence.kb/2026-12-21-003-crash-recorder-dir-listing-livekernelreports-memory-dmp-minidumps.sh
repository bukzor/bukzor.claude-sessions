#!/bin/sh
# Method for 2026-12-21-003-crash-recorder-dir-listing-livekernelreports-memory-dmp-minidumps.md -- re-runnable, and fair game to improve in place
# (unlike the capture, which is append-only).
'bash' '-c' 'ls -la --time-style=full-iso /mnt/c/ProgramData/crash-recorder/ /mnt/c/Windows/LiveKernelReports/ /mnt/c/Windows/LiveKernelReports/* /mnt/c/Windows/Minidump/ 2>&1; ls -la --time-style=full-iso /mnt/c/Windows/MEMORY.DMP 2>&1'
