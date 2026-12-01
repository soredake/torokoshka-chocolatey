$ErrorActionPreference = 'Stop'

$url64      = 'https://github.com/hydralauncher/hydra/releases/download/v4.4.2/hydralauncher-4.4.2-setup.exe'
$checksum64 = '314b137fb8c8d81000f7e2d02e5a7912e065a1bf43feb4ccd1280dab33148296'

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
