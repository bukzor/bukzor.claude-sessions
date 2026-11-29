#!/bin/bash
# Uninstall non-developer junk the user picked from step 004's winget list:
# discontinued or retired software, and the gaming tools. Run from WSL.
# Any of these may show its own uninstaller window or a UAC prompt.
#
# A failed uninstall doesn't stop the script: it's noted, and the list is
# printed at the end.
set -euo pipefail
shopt -s failglob
export DEBUG="${DEBUG:-0}"

onerror() {
  error="$?"
  echo >&2 "ERROR($error)"
  exit "$error"
}
trap onerror ERR

failed=()

# usage: uninstall ID [WINGET-ARGS...]
uninstall() {
  if ! winget.exe uninstall --exact --id "$@" --accept-source-agreements </dev/null; then
    failed+=("$*")
  fi
}

if (( DEBUG > 0 )); then
  set -x
fi

: 'Discontinued in 2021; Google Drive replaced it and is installed'
uninstall 'ARP\Machine\X64\{696895F7-52C7-4C9E-998B-C7E0CC907092}'  # Backup and Sync from Google
: 'Windows blocks what it does'
uninstall 'ARP\Machine\X86\EdgeDeflector'
: 'A Windows 11 upgrade checker, installed twice; this PC is past it'
uninstall Microsoft.WindowsPCHealthCheck --version 4.0.2410.23001
uninstall Microsoft.WindowsPCHealthCheck --version 3.2.2110.14001
: 'Retired by Microsoft'
uninstall 'MSIX\Microsoft.MSPaint_1.0.79.0_x64__8wekyb3d8bbwe'  # Paint 3D
uninstall 'MSIX\Microsoft.People_10.2202.100.0_x64__8wekyb3d8bbwe'
: 'Gaming tools. CurseForge is an Overwolf app, so remove it before Overwolf'
uninstall 'ARP\User\X64\Overwolf_cchhcaiapeikjbdbpfplgmpobbcdkdaphclbmkbj'  # CurseForge
uninstall 'ARP\Machine\X86\Overwolf'
uninstall 'ARP\User\X64\aca90cad-9059-53b1-8dc9-f846273ebdf3'  # U.GG
uninstall ebkr.r2modman
uninstall brianlima.uwphook

if (( ${#failed[@]} > 0 )); then
  printf >&2 'FAILED: %s\n' "${failed[@]}"
  exit 1
fi
