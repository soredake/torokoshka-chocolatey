$ErrorActionPreference = 'Stop'

$url64      = 'https://github.com/hydralauncher/hydra/releases/download/v4.4.3/hydralauncher-4.4.3-setup.exe'
$checksum64 = '4e915ea59955ce86aeb2cbac5e61721ae3a02c4bc99e2e935a82280882f6f453'

$packageArgs = @{
  packageName    = 'hydra-launcher'
  softwareName   = 'Hydra Launcher*'
  fileType       = 'exe'
  url64bit       = $url64
  checksum64     = $checksum64
  checksumType64 = 'sha256'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
