$ErrorActionPreference = 'Stop'

$url      = 'https://wolicheng.com/womic/downloads/WOMicClientSetup6.4.exe'
$checksum = '3e246a963e247f07c0c6ac01c2eb3989715f8a15f93491886107aacf89497f32'

$packageArgs = @{
  packageName    = 'womic'
  softwareName   = 'WO Mic*'
  fileType       = 'exe'
  url            = $url
  checksum       = $checksum
  checksumType   = 'sha256'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs

$installLocation = Get-AppInstallLocation $packageArgs.softwareName
if (!$installLocation)  { Write-Warning "Can't find WO Mic install location"; return }
Write-Host "WO Mic installed to '$installLocation'"

# Register the bin file for the client
Install-BinFile 'WO Mic' $installLocation\WOMicClient.exe
