$ErrorActionPreference = 'Stop'

Uninstall-BinFile 'Hibernate'

$shortcut = Join-Path $env:ProgramData 'Microsoft\Windows\Start Menu\Programs\Hibernate Enable or Disable.lnk'
Remove-Item $shortcut -Force -ErrorAction SilentlyContinue
