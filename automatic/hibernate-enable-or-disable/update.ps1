Import-Module Chocolatey-AU

$releases = 'https://www.sordum.org/9502/hibernate-enable-or-disable-v1-5/'
$url      = 'https://www.sordum.org/files/download/hibernate-enable-or-disable/Hibernate.zip'

function global:au_SearchReplace {
    @{
        'tools\chocolateyInstall.ps1' = @{
            "(?i)(^\s*url\s*=\s*)('.*')"      = "`$1'$($Latest.URL32)'"
            "(?i)(^\s*checksum\s*=\s*)('.*')" = "`$1'$($Latest.Checksum32)'"
        }
    }
}

function global:au_GetLatest {
    $download_page = Invoke-WebRequest -Uri $releases -UseBasicParsing

    # The product page title carries the version, e.g. "Hibernate Enable or Disable v1.5"
    if ($download_page.Content -notmatch 'Hibernate Enable or Disable v([0-9.]+)') {
        throw "Could not find the version on the product page"
    }
    $version = $Matches[1]
    if ($version -match '^\d+\.\d+$') { $version = "$version.0" } # chocolatey requires 3-part versions

    # Sordum serves the current version from a stable (unversioned) download URL.
    return @{
        URL32   = $url
        Version = $version
    }
}

update -ChecksumFor 32
