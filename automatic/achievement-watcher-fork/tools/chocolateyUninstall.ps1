$ErrorActionPreference = 'Stop'

$roots = @(
  'HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall',
  'HKLM:\Software\Microsoft\Windows\CurrentVersion\Uninstall',
  'HKLM:\Software\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall'
)

$arp = $roots | ForEach-Object { Get-ChildItem $_ -ErrorAction SilentlyContinue } |
  Where-Object {
    $p = $_ | Get-ItemProperty -ErrorAction SilentlyContinue
    $p.DisplayName -like 'Achievement Watcher*' -and $p.UninstallString -like '*Achievement Watcher*'
  } |
  Select-Object -First 1

if (!$arp) {
  Write-Warning 'Achievement Watcher uninstall entry not found; nothing to uninstall.'
  return
}

$props = $arp | Get-ItemProperty
$uninstallExe = if ($props.UninstallString -match '^"([^"]+)"') { $Matches[1] } else { ($props.UninstallString -split ' ')[0] }
$installDir = Split-Path -Parent $uninstallExe

# The fork's electron-builder uninstaller exits 0 without uninstalling when
# run silently, so verify its work and fall back to a manual per-user purge
# (app dir, registry entry, shortcuts) if the ARP entry survives.
$proc = Start-Process -FilePath $uninstallExe -ArgumentList '/S', '/currentuser' -Wait -PassThru
Write-Host "Vendor uninstaller exited with code $($proc.ExitCode)."

Start-Sleep -Seconds 3
$arp = $roots | ForEach-Object { Get-ChildItem $_ -ErrorAction SilentlyContinue } |
  Where-Object { ($_.PSChildName -eq $arp.PSChildName) } |
  Select-Object -First 1

if ($arp) {
  Write-Warning 'Vendor uninstaller did not remove the application; cleaning up manually.'
  if (Test-Path $installDir) { Remove-Item $installDir -Recurse -Force }
  Remove-Item $arp.PSPath -Force
}

$shortcutDirs = @(
  "$env:APPDATA\Microsoft\Windows\Start Menu\Programs",
  "$env:ProgramData\Microsoft\Windows\Start Menu\Programs",
  "$env:USERPROFILE\Desktop"
)
foreach ($dir in $shortcutDirs) {
  Get-ChildItem $dir -Filter 'Achievement Watcher.lnk' -ErrorAction SilentlyContinue | Remove-Item -Force
}
