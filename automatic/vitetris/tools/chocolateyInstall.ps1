$ErrorActionPreference = 'Stop'

$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$archive = Get-ChildItem $toolsDir -Filter 'vitetris-*win*.zip' | Select-Object -First 1
$checksum = '76398C3382EB5C963482994ABD559C4E8BCE38CBC596D3BF5AD88B2D6A782372'

Install-ChocolateyZipPackage -PackageName 'vitetris' `
  -FileFullPath $archive.FullName `
  -UnzipLocation $toolsDir `
  -Checksum $checksum `
  -ChecksumType 'sha256'

# tetris is the console build, tetrisal the Allegro build recommended upstream.
Install-BinFile 'tetris' (Join-Path $toolsDir 'tetris.exe')
Install-BinFile 'tetrisal' (Join-Path $toolsDir 'tetrisal.exe')

Remove-Item $archive.FullName -Force -ErrorAction SilentlyContinue
