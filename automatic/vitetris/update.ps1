Import-Module Chocolatey-AU

$releasesApi = 'https://api.github.com/repos/vicgeralds/vitetris/releases?per_page=100'

function global:au_SearchReplace {
  @{
    ".\tools\chocolateyInstall.ps1" = @{
      "(?i)(\`$checksum\s*=\s*)'[0-9A-Fa-f]{64}'" = "`$1'$($Latest.Checksum32)'"
    }
    ".\legal\VERIFICATION.txt" = @{
      "(?i)^(\s*32-Bit:)\s+.*"     = "`${1} $($Latest.URL32)"
      "(?i)^(\s*checksum32:)\s+.*" = "`${1} $($Latest.Checksum32)"
    }
    ".\vitetris.nuspec" = @{
      "(\<version\>)[^\<]+(\</version\>)" = "`${1}$($Latest.Version)`${2}"
    }
  }
}

# The ZIP is embedded in the package: download it into tools/ where
# chocolateyInstall.ps1 picks it up and hashes it for the VERIFICATION file.
function global:au_BeforeUpdate { Get-RemoteFiles -Purge }

function global:au_GetLatest {
  $headers = @{ 'User-Agent' = 'chocolatey-au' }
  $releases = Invoke-RestMethod -Uri $releasesApi -Headers $headers -UseBasicParsing

  # Only some releases ship a Windows build; the newer tags are source-only.
  foreach ($release in $releases) {
    foreach ($asset in $release.assets) {
      if ($asset.name -match '^vitetris-(\d+(?:\.\d+)*)-win\.zip$') {
        return @{
          Version = $Matches[1]
          URL32   = $asset.browser_download_url
        }
      }
    }
  }

  throw 'No Windows build found in the GitHub releases'
}

update -NoCheckUrl -ChecksumFor none
