$ErrorActionPreference = 'Stop'

$url64      = 'https://github.com/Bill-Stewart/SyncthingWindowsSetup/releases/download/v2.1.1/syncthing-windows-setup-v2.1.1.exe'
$checksum64 = 'dd255e8b8e59a0fff25a0e09959a2c76f10fce91bfdc8ab931d3436f483fce51'

$packageArgs = @{
  packageName    = 'syncthing-windows-setup'
  softwareName   = 'Syncthing*'
  fileType       = 'exe'
  url64bit       = $url64
  checksum64     = $checksum64
  checksumType64 = 'sha256'
  # Bill Stewart's Inno Setup script uses /silent (not Inno's /VERYSILENT);
  # /allusers installs the Windows service and firewall rule for all users.
  silentArgs     = '/allusers /silent'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
