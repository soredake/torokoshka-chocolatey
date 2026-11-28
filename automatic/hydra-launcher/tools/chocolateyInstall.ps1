$ErrorActionPreference = 'Stop'

$url64      = 'https://github.com/hydralauncher/hydra/releases/download/v4.4.1/hydralauncher-4.4.1-setup.exe'
$checksum64 = '861f0248e0c1d842d322eafa37c38dd5abc86355eed20649439bc84048ed1521'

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
