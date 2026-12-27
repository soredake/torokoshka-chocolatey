Import-Module Chocolatey-AU
Import-Module "$PSScriptRoot\..\..\scripts\au_extensions.psm1"

function global:au_SearchReplace {
    @{
        'tools\chocolateyInstall.ps1' = @{
            "(?i)(^\s*(\$)url64\s*=\s*)('.*')"      = "`$1'$($Latest.URL64)'"
            "(?i)(^\s*(\$)checksum64\s*=\s*)('.*')" = "`$1'$($Latest.Checksum64)'"
        }
    }
}

function global:au_GetLatest {
    $release = Get-GitHubRelease BlueHeisenberg SCSKiller

    $asset = $release.assets | Where-Object name -eq 'SCSKiller-Setup.exe' | Select-Object -First 1
    if (!$asset) { throw "Could not find SCSKiller-Setup.exe in the latest release" }

    $version = $release.tag_name -replace '^v'

    return @{
        URL64   = $asset.browser_download_url
        Version = $version
    }
}

update -ChecksumFor 64
