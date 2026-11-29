#!/usr/bin/env powershell
#Requires -RunAsAdministrator
# Delete what Overwolf and its CurseForge app left behind after step 005.
# None of it has been used since 2022, and the user agreed to delete it.
# Admin is needed only for Program Files; the rest is the user's own profile.
$ErrorActionPreference = 'Stop'
foreach ($dir in @(
    'C:\Program Files (x86)\Overwolf',
    "$env:LOCALAPPDATA\Overwolf",
    "$env:USERPROFILE\curseforge")) {
  if (Test-Path -LiteralPath $dir) {
    Remove-Item -LiteralPath $dir -Recurse -Force
    "deleted: $dir"
  } else { "already gone: $dir" }
}
