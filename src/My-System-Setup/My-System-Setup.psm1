$Public = Get-ChildItem "$PSScriptRoot/public/*.ps1" -Recurse
$Private = Get-ChildItem "$PSScriptRoot/private/*.ps1" -Recurse

foreach ($file in @($Private) + @($Public)) {
    . $file.FullName
}


Export-ModuleMember -Function $Public.BaseName