$ErrorActionPreference = 'Stop'

# The Electron builder uninstaller is registered in ARP; run it silently.
$keys = @(
  'HKLM:\Software\Microsoft\Windows\CurrentVersion\Uninstall\*'
  'HKLM:\Software\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*'
  'HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\*'
)

$arp = Get-ItemProperty $keys -ErrorAction SilentlyContinue |
  Where-Object { $_.DisplayName -like 'Freebuff*' -and $_.UninstallString } |
  Select-Object -First 1

if (!$arp) {
  Write-Warning 'Freebuff uninstall entry not found; nothing to uninstall.'
  return
}

$exe = if ($arp.UninstallString -match '^"([^"]+)"') { $Matches[1] } else { ($arp.UninstallString -split ' ')[0] }

# /S has to come first: the installer keeps the install mode switch and skips
# the confirmation dialog only when the silence switch leads the arguments.
$arguments = @('/S')
if ($arp.UninstallString -match '(?i)/allusers') { $arguments += '/allusers' }
elseif ($arp.UninstallString -match '(?i)/currentuser') { $arguments += '/currentuser' }

$proc = Start-Process -FilePath $exe -ArgumentList $arguments -Wait -PassThru
if ($proc.ExitCode -ne 0) {
  throw "Freebuff uninstaller exited with code $($proc.ExitCode)"
}

# The uninstaller removes the files but leaves the empty install directory.
$installDir = Split-Path $exe
if ((Test-Path $installDir) -and !(Get-ChildItem $installDir -Force)) {
  Remove-Item $installDir -Force -ErrorAction SilentlyContinue
}
