$ErrorActionPreference = 'Stop'

$url64      = 'https://s7-releases.stacher-cloud.com/s7-releases/stacher-7.1.13-setup.exe'
$checksum64 = '250116fd73f056feedfa6ddff5e54644015a7fa48c908965f05a96b8b7b8a702'

$packageArgs = @{
  packageName    = 'stacher7'
  softwareName   = 'Stacher7'
  fileType       = 'exe'
  url64bit       = $url64
  checksum64     = $checksum64
  checksumType64 = 'sha256'
  # Squirrel installer; --silent skips the UI, the install is per-user.
  silentArgs     = '--silent'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
