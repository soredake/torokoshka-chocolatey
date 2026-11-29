$ErrorActionPreference = 'Stop'

$url64      = 'https://github.com/BlueHeisenberg/SCSKiller/releases/download/v1.4.9/SCSKiller-Setup.exe'
$checksum64 = '44f24c90d623fc358953d60fe2e03bff173beea1ca1be2dd6dfef11c726528bb'

$packageArgs = @{
  packageName    = 'scskiller'
  softwareName   = 'SCSKiller*'
  fileType       = 'exe'
  url64bit       = $url64
  checksum64     = $checksum64
  checksumType64 = 'sha256'
  silentArgs     = '--silent'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
