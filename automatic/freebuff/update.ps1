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

function global:au_AfterUpdate {
    Set-DescriptionFromReadme -Package $args[0] -SkipFirst 2
}

function global:au_GetLatest {
    $updateUrl = 'https://freebuff.com/api/desktop/download/windows'

    # The vendor download endpoint answers with a redirect to the current
    # versioned GitHub release asset, so read the Location header instead of
    # downloading the file.
    $request = [System.Net.HttpWebRequest]::Create($updateUrl)
    $request.AllowAutoRedirect = $false
    $request.Method = 'GET'

    try {
        $response = $request.GetResponse()
    }
    catch [System.Net.WebException] {
        $response = $_.Exception.Response
    }

    $url64 = $response.Headers['Location']
    $response.Close()

    if ($url64 -notmatch '(?i)/Freebuff-(\d+(?:\.\d+)+)-win-x64\.exe$') {
        throw "Could not determine the version from the installer URL: $url64"
    }

    return @{
        URL64   = $url64
        Version = $Matches[1]
    }
}

update -ChecksumFor 64
