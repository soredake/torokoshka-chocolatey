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
    $updateUrl = 'https://api.stacher.io/api/update/windows/x64/latest'

    # The vendor update endpoint answers with a 303 redirect to the current
    # installer, so read the Location header instead of downloading the file.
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

    if ($url64 -notmatch '(?i)/stacher-(\d+(?:\.\d+)+)-setup\.exe$') {
        throw "Could not determine the version from the installer URL: $url64"
    }

    return @{
        URL64   = $url64
        Version = $Matches[1]
    }
}

update -ChecksumFor 64
