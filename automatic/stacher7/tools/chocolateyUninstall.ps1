$ErrorActionPreference = 'Stop'

# Stacher uses a Squirrel installer whose uninstaller is registered as
# "Update.exe --uninstall"; chocolatey's auto uninstaller does not handle that
# type reliably, so uninstall through the ARP entry explicitly.
$keys = @(
  'HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\Stacher7'
  'HKLM:\Software\Microsoft\Windows\CurrentVersion\Uninstall\Stacher7'
)

$arp = $null
foreach ($key in $keys) {
  $arp = Get-ItemProperty $key -ErrorAction SilentlyContinue
  if ($arp) { break }
}

if (!$arp -or !$arp.UninstallString) {
  Write-Warning 'Stacher7 uninstall entry not found; nothing to uninstall.'
  return
}

$exe = if ($arp.UninstallString -match '^"([^"]+)"') { $Matches[1] } else { ($arp.UninstallString -split ' ')[0] }

$proc = Start-Process -FilePath $exe -ArgumentList '--uninstall', '--silent' -Wait -PassThru
if ($proc.ExitCode -ne 0) {
  throw "Stacher7 uninstaller exited with code $($proc.ExitCode)"
}

# Squirrel only marks its directory with a .dead file and leaves the files for
# a later Update.exe run, so clean up what it leaves behind.
$installDir = Split-Path $exe
if (Test-Path (Join-Path $installDir '.dead')) {
  Remove-Item $installDir -Recurse -Force -ErrorAction SilentlyContinue
}

$startMenuDir = Join-Path $env:APPDATA 'Microsoft\Windows\Start Menu\Programs\Stacher'
if ((Test-Path $startMenuDir) -and !(Get-ChildItem $startMenuDir -Force)) {
  Remove-Item $startMenuDir -Force -ErrorAction SilentlyContinue
}
