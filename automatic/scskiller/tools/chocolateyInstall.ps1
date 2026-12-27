$ErrorActionPreference = 'Stop'

$url64      = 'https://github.com/BlueHeisenberg/SCSKiller/releases/download/v1.4.11/SCSKiller-Setup.exe'
$checksum64 = '5e72092288e6b6b9283a394561603eef603efa0f1ac62703a1287166aa8ba375'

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
