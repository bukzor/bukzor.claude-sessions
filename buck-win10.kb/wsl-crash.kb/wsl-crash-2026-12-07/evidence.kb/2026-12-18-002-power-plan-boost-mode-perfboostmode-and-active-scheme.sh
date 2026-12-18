#!/bin/sh
# Method for 2026-12-18-002-power-plan-boost-mode-perfboostmode-and-active-scheme.md -- re-runnable, and fair game to improve in place
# (unlike the capture, which is append-only).
'powershell' '-Command' 'powercfg /getactivescheme; powercfg /query SCHEME_CURRENT SUB_PROCESSOR PERFBOOSTMODE'
