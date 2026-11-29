$ErrorActionPreference = 'Stop'

# SCSKiller uses a Clowd.Squirrel per-user installer whose uninstaller is
# registered as "Update.exe" -- chocolatey's auto uninstaller does not handle
# that type reliably, so uninstall through the ARP entry explicitly.
$arp = Get-ItemProperty 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\SCSKiller.App' -ErrorAction SilentlyContinue
if (!$arp -or !$arp.UninstallString) {
  Write-Warning 'SCSKiller uninstall entry not found; nothing to uninstall.'
  return
}

$exe = if ($arp.UninstallString -match '^"([^"]+)"') { $Matches[1] } else { ($arp.UninstallString -split ' ')[0] }

$proc = Start-Process -FilePath $exe -ArgumentList '--uninstall', '--silent' -Wait -PassThru
if ($proc.ExitCode -ne 0) {
  throw "SCSKiller uninstaller exited with code $($proc.ExitCode)"
}
