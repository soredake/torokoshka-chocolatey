$ErrorActionPreference = 'Stop'

$url64      = 'https://github.com/darktakayanagi/Achievement-Watcher/releases/download/2.0.32/Achievement.Watcher.Setup.2.0.32.exe'
$checksum64 = 'd4305b414040e4a17c13902050dabb9070bcf2467858f551c3e2ab7976e06ad7'

$packageArgs = @{
  packageName    = 'achievement-watcher-fork'
  softwareName   = 'Achievement Watcher*'
  fileType       = 'exe'
  url64bit       = $url64
  checksum64     = $checksum64
  checksumType64 = 'sha256'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
