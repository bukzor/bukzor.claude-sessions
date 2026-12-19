#Requires -RunAsAdministrator
# LHM crash-recorder guard (wsl-crash-2026-12-07). Runs as SYSTEM from task
# "LibreHardwareMonitor-guard": every 5 min, and 30 s after each resume.
# Installed copy: C:\ProgramData\crash-recorder\lhm-guard.ps1 (admin-only ACL);
# source of truth: remediations.kb/lhm-guard.ps1, deployed by crash-recorder-lhm.ps1.
#
# Why: LHM 0.9.6 resets its hardware list on resume, and its logger, racing that
# reset, can create the day's CSV with zero sensors. That file stays sensor-less
# all day, even across restarts (findings.kb/lhm-recorder-blind-after-resume.md;
# upstream fix: LibreHardwareMonitor PR #2586). Retire this guard once a release
# carrying that fix is installed.
param([string]$Dir = 'C:\Users\worki\AppData\Local\Microsoft\WinGet\Packages\LibreHardwareMonitor.LibreHardwareMonitor_Microsoft.Winget.Source_8wekyb3d8bbwe')

$ErrorActionPreference = 'Stop'
$log = 'C:\ProgramData\crash-recorder\lhm-guard.log'
function Say($msg) { Add-Content -Path $log -Value ('{0:yyyy-MM-ddTHH:mm:sszzz} {1}' -f (Get-Date), $msg) }

$staleAfter = [TimeSpan]::FromSeconds(90)   # interval is 1 s; LHM's start-up delay is ~5 s
$keepDays = 60
$now = Get-Date
$proc = Get-Process LibreHardwareMonitor -ErrorAction Ignore | Select-Object -First 1
$newest = Get-ChildItem $Dir -Filter 'LibreHardwareMonitorLog-*.csv' | Sort-Object LastWriteTime | Select-Object -Last 1
$today = Join-Path $Dir ('LibreHardwareMonitorLog-{0:yyyy-MM-dd}.csv' -f $now)

$problem = $null
if (-not $proc) {
    $problem = 'not running'
} elseif ((Test-Path $today) -and -not ((Get-Content $today -TotalCount 1 -Encoding Ascii) -like ',/*')) {
    $problem = 'today''s CSV has no sensor columns (poisoned header)'
} elseif (($now - $proc.StartTime) -gt $staleAfter -and (-not $newest -or ($now - $newest.LastWriteTime) -gt $staleAfter)) {
    $problem = 'no CSV write for over {0:N0} s' -f $staleAfter.TotalSeconds
}

if ($problem) {
    if ($proc) { $proc | Stop-Process -Force; Start-Sleep -Seconds 2 }
    if ((Test-Path $today) -and -not ((Get-Content $today -TotalCount 1 -Encoding Ascii) -like ',/*')) {
        $aside = Join-Path $Dir 'poisoned'
        New-Item -ItemType Directory -Force $aside | Out-Null
        Move-Item $today (Join-Path $aside ('LibreHardwareMonitorLog-{0:yyyy-MM-dd-HHmmss}.csv' -f $now))
    }
    Start-ScheduledTask -TaskName LibreHardwareMonitor
    Say "healed: $problem"
}

Get-ChildItem $Dir -Filter 'LibreHardwareMonitorLog-*.csv' |
    Where-Object { $_.LastWriteTime -lt $now.AddDays(-$keepDays) } |
    ForEach-Object { Remove-Item $_.FullName; Say "pruned $($_.Name)" }

# Perf-counter recorder (../../unresponsive-2026-12-19/remediations.kb/perf-counter-log.md):
# restart the collector if it stopped, and keep only the newest 6 hourly files
# (about 2 GB at ~90 KB/s). Isolated so a failure here never blocks the LHM heal above.
try {
    $st = logman query crash-recorder-perf 2>$null | Select-String '^Status:\s+(\S+)' | Select-Object -First 1
    if ($st -and $st.Matches[0].Groups[1].Value -ne 'Running') {
        logman start crash-recorder-perf | Out-Null
        Say 'healed: perf collector was not running'
    }
    Get-ChildItem 'C:\ProgramData\crash-recorder' -Filter 'perf*.blg' |
        Sort-Object LastWriteTime -Descending | Select-Object -Skip 6 |
        ForEach-Object { Remove-Item $_.FullName; Say "pruned $($_.Name)" }
} catch { Say "perf section failed: $_" }
