$ErrorActionPreference = 'Stop'
Start-Transcript -Path "$PSScriptRoot\elevated.log" | Out-Null
$failed = @()
function Step([string]$name, [scriptblock]$body) {
  Write-Host "== $name"
  try {
    $global:LASTEXITCODE = 0
    & $body
    if ($LASTEXITCODE) { throw "exit code $LASTEXITCODE" }
  } catch {
    Write-Host "FAILED: $name -- $_"
    $script:failed += $name
  }
}

$npcap = 'C:\Program Files\Npcap\uninstall.exe'
Step 'Npcap (its uninstaller asks questions; answer them)' {
  if (Test-Path -LiteralPath $npcap) {
    # -Wait also waits for child processes: NSIS uninstallers re-launch
    # themselves from %TEMP%.
    Start-Process -FilePath $npcap -Wait
    if (Test-Path -LiteralPath $npcap) { throw 'uninstall.exe is still present' }
  } else { 'already gone' }
}

# Both are winget ARP ids. winget exits non-zero when the package is absent.
foreach ($p in @(
    @('Windows SDK AddOn', 'ARP\Machine\X86\{E18618EC-D9DB-4BCE-B382-85ADA2CBB340}'),
    @('Visual Studio Installer', 'ARP\Machine\X64\{6F320B93-EE3C-4826-85E0-ADF79F8D4C61}'))) {
  $id = $p[1]
  Step $p[0] { winget uninstall --exact --id $id --accept-source-agreements }
}

$incredibuild = 'HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\XoreaxIncrediBuild'
Step 'IncrediBuild orphaned uninstall entry' {
  if (Test-Path -LiteralPath $incredibuild) { Remove-Item -LiteralPath $incredibuild } else { 'already gone' }
}

if ($failed) { "FAILED: $($failed -join '; ')" }
Stop-Transcript | Out-Null
exit $failed.Count
