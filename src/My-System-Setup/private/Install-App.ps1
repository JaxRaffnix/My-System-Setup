function Install-App {
    <#
    .SYNOPSIS
        Installs an application via winget.

    .DESCRIPTION
        Ensures winget is available, installs the application specified by AppId,
        and cleans up desktop shortcuts after installation.

    .PARAMETER AppId
        The winget package identifier of the application to install.

    .EXAMPLE
        Install-App -AppId "gerardog.gsudo"
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory)]
        [ValidateNotNullOrEmpty()]
        [string]$AppId
    )

    # Messages indicating app is already installed
    #     "No newer package versions are available from the configured sources",
    #     "The specified application is already installed",
    #     "is already installed",
    #     "Installer failed with exit code: 29",
    #     "In den konfigurierten Quellen sind keine neueren Paketversionen verfügbar."

    $AllowedShortCuts = Get-ChildItem "$env:USERPROFILE\Desktop" -Filter "*.lnk" -ErrorAction SilentlyContinue | Select-Object -ExpandProperty Name

    Install-PSModule -Name "Microsoft.WinGet.Client"

    if ([bool](Get-WinGetPackage -Id $Name -MatchOption Equals -ErrorAction SilentlyContinue)) {
        Write-Verbose "App '$Name' is already installed."
        return
    }

    try {
        if ($PSCmdlet.ShouldProcess($AppId, "Install application")) {
            Write-Verbose "Installing application: $AppId"

            Install-WinGetPackage `
                -Id $AppId `
                -MatchOption Equals `
                -Mode Silent `
                -ErrorAction Stop

        Refresh-EnvironmentVariables
        }
    }
    catch {
        Throw "An unexpected error occurred while installing '$AppId'. Error: $_"
    }
    finally {
        Sync-Shortcuts -Path "$env:USERPROFILE\Desktop" -AllowedShortcuts $AllowedShortcuts
        Sync-Shortcuts -Path "$env:PUBLIC\Desktop" -AllowedShortcuts $AllowedShortcuts
    }
}
