Import-Module Chocolatey-AU
Import-Module "$PSScriptRoot\..\..\scripts\au_extensions.psm1"

function global:au_SearchReplace {
    @{
        ".\legal\VERIFICATION.txt" = @{
            "(?i)(\s+x32:).*"     = "`${1} $($Latest.URL32)"
            "(?i)(\s+x64:).*"     = "`${1} $($Latest.URL64)"
            "(?i)(checksum32:).*" = "`${1} $($Latest.Checksum32)"
            "(?i)(checksum64:).*" = "`${1} $($Latest.Checksum64)"
        }
    }
}

# The binaries are embedded in the package: download both architectures
# into tools/ (keeping their original names) at update time.
function global:au_BeforeUpdate { Get-RemoteFiles -Purge -NoSuffix }

function global:au_GetLatest {
    $release = Get-GitHubRelease stax76 run-hidden

    $asset32 = $release.assets | Where-Object name -eq 'run-hidden.exe' | Select-Object -First 1
    $asset64 = $release.assets | Where-Object name -eq 'run-hidden64.exe' | Select-Object -First 1
    if (!$asset32 -or !$asset64) { throw "Could not find the run-hidden binaries in the latest release" }

    $version = $release.tag_name -replace '^v'
    if ($version -match '^\d+\.\d+$') { $version = "$version.0" } # chocolatey requires 3-part versions

    return @{
        URL32   = $asset32.browser_download_url
        URL64   = $asset64.browser_download_url
        Version = $version
    }
}

update -ChecksumFor none
