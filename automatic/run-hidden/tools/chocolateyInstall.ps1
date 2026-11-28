$ErrorActionPreference = 'Stop'

$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition

# The package embeds both architectures; use the one matching the OS.
$exe = if ([Environment]::Is64BitOperatingSystem) { 'run-hidden64.exe' } else { 'run-hidden.exe' }

Install-BinFile 'run-hidden' (Join-Path $toolsDir $exe)
