$ErrorActionPreference = 'Stop'

$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition

$url      = 'https://www.sordum.org/files/download/hibernate-enable-or-disable/Hibernate.zip'
$checksum = 'c62d7d92cd3d09845e4120b60033d3a2e97bb739e73c9f2bd5c8f77a17a8bade'

$packageArgs = @{
  packageName   = 'hibernate-enable-or-disable'
  url           = $url
  checksum      = $checksum
  checksumType  = 'sha256'
  unzipLocation = $toolsDir
}

Install-ChocolateyZipPackage @packageArgs

# Shim the architecture-appropriate binary (the zip contains both).
$exe = if ([Environment]::Is64BitOperatingSystem) { Join-Path $toolsDir 'Hibernate\Hibernate_x64.exe' } else { Join-Path $toolsDir 'Hibernate\Hibernate.exe' }

Install-BinFile 'Hibernate' $exe

# Create an all-users Start Menu shortcut (chocolatey installs elevated).
$shortcut = Join-Path $env:ProgramData 'Microsoft\Windows\Start Menu\Programs\Hibernate Enable or Disable.lnk'
Install-ChocolateyShortcut -ShortcutFilePath $shortcut -TargetPath $exe -WorkingDirectory (Split-Path $exe)
