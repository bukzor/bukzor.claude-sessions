#!/bin/bash
# Undo part of step 005, and finish another part of it:
# - reinstall r2modman: its mod profiles (%APPDATA%\r2modmanPlus-local,
#   18 GB, last modified 2026-11-22) may be in use by the user's son's friends.
# - delete U.GG's leftover data (%APPDATA%\u.gg, 1.2 GB, last modified 2026-06).
set -euo pipefail
shopt -s failglob
export DEBUG="${DEBUG:-0}"

onerror() {
  error="$?"
  echo >&2 "ERROR($error)"
  exit "$error"
}
trap onerror ERR

if (( DEBUG > 0 )); then
  set -x
fi

winget.exe install --exact --id ebkr.r2modman --accept-source-agreements --accept-package-agreements </dev/null
powershell -Command 'Remove-Item -LiteralPath "$env:APPDATA\u.gg" -Recurse -Force; "u.gg exists after: " + (Test-Path -LiteralPath "$env:APPDATA\u.gg")'
