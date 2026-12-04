$ErrorActionPreference = 'Stop'

$url64      = 'https://github.com/CodebuffAI/codebuff-community/releases/download/freebuff-desktop-v0.0.209/Freebuff-0.0.209-win-x64.exe'
$checksum64 = '3cddcb592267377eded89f86e1d34fe2da6c584f8cf26faadaf53e4a9ef19a2b'

$packageArgs = @{
  packageName    = 'freebuff'
  softwareName   = 'Freebuff'
  fileType       = 'exe'
  url64bit       = $url64
  checksum64     = $checksum64
  checksumType64 = 'sha256'
  # Electron builder one-click NSIS installer: /S skips the UI. The vendor
  # build is per-user only, so the app installs into the profile of the user
  # running the install.
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
