#!/usr/bin/env powershell
$ErrorActionPreference = 'Stop'
$key = Get-Item HKCU:\Environment

# Raw value: keeps %VARS% unexpanded, and the value stays REG_EXPAND_SZ.
$old = $key.GetValue('Path', $null, 'DoNotExpandEnvironmentNames')

"old User PATH: $old"

$seen = @{}
$keep = foreach ($entry in $old -split ';') {
  if (-not $entry) { continue }

  $dir = [Environment]::ExpandEnvironmentVariables($entry).TrimEnd('\')

  if (-not (Test-Path -LiteralPath $dir)) { Write-Host "drop (missing): $entry"; continue }
  if ($seen[$dir.ToLower()]) { Write-Host "drop (duplicate): $entry"; continue }

  $seen[$dir.ToLower()] = $true
  $entry
}

$new = $keep -join ';'

if ($new -eq $old) { 'User PATH: nothing to change'; exit 0 }

Set-ItemProperty HKCU:\Environment -Name Path -Value $new -Type ExpandString

# Setting and clearing a dummy variable through .NET broadcasts WM_SETTINGCHANGE,
# so programs started after this (Explorer, new terminals) see the new PATH.
[Environment]::SetEnvironmentVariable('_PathRefresh', '1', 'User')
[Environment]::SetEnvironmentVariable('_PathRefresh', $null, 'User')

"new User PATH: $new"
