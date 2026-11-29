#!/bin/bash
# Finish the 2026-11-29 Windows dev-tool cleanup. Run from WSL. Rerunning it is
# safe: a step whose target is already gone is skipped.
#
# 1. (no admin) Vulkan SDK leftovers: its stale HKCU uninstall entry and the
#    empty D:\lib\VulkanSDK folder.
# 2. (no admin) User PATH: drop entries whose folder no longer exists (Python\bin,
#    PyCharm\bin, C:\tools\neovim\...) and duplicates. The old value is printed
#    first, so it can be restored. Machine PATH is left alone: every entry in it
#    exists, though C:\WINDOWS\* appears three times.
# 3. (admin, one UAC prompt) Npcap's own uninstaller, which asks questions of its
#    own; Windows SDK AddOn; Visual Studio Installer; IncrediBuild's orphaned
#    registry entry. Its transcript is copied to $run/elevated.log.
set -euo pipefail
shopt -s failglob
export DEBUG="${DEBUG:-0}"

onerror() {
  error="$?"
  echo >&2 "ERROR($error)"
  exit "$error"
}
trap onerror ERR

run="$(readlink -f "${0%.sh}.d")"  # helper files: the sibling <script>.d/
# The elevated half runs from Windows %TEMP%: an elevated process may be unable
# to read \\wsl.localhost\ paths.
wintemp="$(wslpath -u "$(cd /mnt/c && cmd.exe /c 'echo %TEMP%' | tr -d '\r')")/bukzor-dev-cleanup"
vulkan_key='HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\xx{f1455f94-4465-44a9-b556-e5f17ad62c6b}'
vulkan_dir=/mnt/d/lib/VulkanSDK

# usage: ps FILE.ps1 -- run a script in a normal, non-elevated PowerShell
ps() { (cd /mnt/c && powershell.exe -NoProfile -ExecutionPolicy Bypass -File "$(wslpath -w "$1")" </dev/null) | tr -d '\r'; }

if (( DEBUG > 0 )); then
  set -x
fi

mkdir -p "$wintemp"

: 'Vulkan SDK: stale uninstall entry (the SDK files are already gone)'
if (cd /mnt/c && reg.exe query "$vulkan_key" >/dev/null 2>&1); then
  (cd /mnt/c && reg.exe delete "$vulkan_key" /f) | tr -d '\r'
fi
: 'Vulkan SDK: empty folder; rmdir refuses if anything is in it'
if [[ -d "$vulkan_dir" ]]; then
  rmdir "$vulkan_dir"
fi

: 'User PATH: drop missing and duplicate entries'
ps "$run/user-path.ps1"

: 'Admin steps: one UAC prompt, then wait for the elevated window to finish'
cp "$run/elevated.ps1" "$wintemp/"
ps1="$(wslpath -w "$wintemp/elevated.ps1")"
status=$(
  cd /mnt/c &&
  powershell.exe -NoProfile -Command "
    \$p = Start-Process powershell.exe -Verb RunAs -Wait -PassThru -ArgumentList '-NoProfile','-ExecutionPolicy','Bypass','-File','\"$ps1\"'
    \$p.ExitCode" </dev/null |
    tr -d '\r'
)
tr -d '\r' < "$wintemp/elevated.log" | tee "$run/elevated.log"
exit "$status"
