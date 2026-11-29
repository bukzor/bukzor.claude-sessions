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
#    registry entry. elevated.ps1 declares `#Requires -RunAsAdministrator`,
#    so ~/bin/wsl-only/powershell runs it under sudo.exe.
#
# Registry keys this deletes are exported first, to <script>.d/backup/.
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
uninstall='SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall'
vulkan_key="HKCU\\$uninstall\\xx{f1455f94-4465-44a9-b556-e5f17ad62c6b}"
incredibuild_key='HKLM\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\XoreaxIncrediBuild'
vulkan_dir=/mnt/d/lib/VulkanSDK

# usage: backup KEY NAME -- export KEY to backup/NAME.reg, if KEY exists
backup() {
  if reg.exe query "$1" >/dev/null 2>&1; then
    reg.exe export "$1" "$(wslpath -w "$run/backup")\\$2.reg" /y | tr -d '\r'
  fi
}

if (( DEBUG > 0 )); then
  set -x
fi

mkdir -p "$run/backup"
backup "$vulkan_key" vulkan-sdk-uninstall-entry
backup "$incredibuild_key" incredibuild-uninstall-entry

: 'Vulkan SDK: stale uninstall entry (the SDK files are already gone)'
if reg.exe query "$vulkan_key" >/dev/null 2>&1; then
  reg.exe delete "$vulkan_key" /f | tr -d '\r'
fi
: 'Vulkan SDK: empty folder; rmdir refuses if anything is in it'
if [[ -d "$vulkan_dir" ]]; then
  rmdir "$vulkan_dir"
fi

: 'User PATH: drop missing and duplicate entries'
"$run/user-path.ps1"

: 'Admin steps: one UAC prompt; exits with the number of failed steps'
"$run/elevated.ps1"
