Import-Module Chocolatey-AU
Import-Module "$PSScriptRoot\..\..\scripts\au_extensions.psm1"

function global:au_SearchReplace {
    @{
        'tools\chocolateyInstall.ps1' = @{
            "(?i)(^\s*(\$)url64\s*=\s*)('.*')"      = "`$1'$($Latest.URL64)'"
            "(?i)(^\s*(\$)checksum64\s*=\s*)('.*')" = "`$1'$($Latest.Checksum64)'"
        }
        '.\hydra-launcher.nuspec' = @{
            "(?i)(\<releaseNotes\>)[^\<]+(\</releaseNotes\>)" = "`${1}$($Latest.ReleaseNotes)`${2}"
        }
    }
}

function global:au_AfterUpdate {
    Set-DescriptionFromReadme -Package $args[0] -SkipFirst 2
}

function global:au_GetLatest {
    $release = Get-GitHubRelease hydralauncher hydra

    $asset = $release.assets | Where-Object name -match '^hydralauncher-[0-9.]+-setup\.exe$' | Select-Object -First 1
    if (!$asset) { throw "Could not find the setup installer in the latest release" }

    $version = $release.tag_name -replace '^v'

    return @{
        URL64        = $asset.browser_download_url
        Version      = $version
        ReleaseNotes = "https://github.com/hydralauncher/hydra/releases/tag/v$version"
    }
}

update -ChecksumFor 64
