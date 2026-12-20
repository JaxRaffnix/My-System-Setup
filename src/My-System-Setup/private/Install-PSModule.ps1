function Install-PSModule {
    <#
    .SYNOPSIS
        Installs and imports a PowerShell module.

    .DESCRIPTION
        Ensures required tools (e.g. gsudo) are available, installs the specified PowerShell module,
        and imports it into the current session.

    .PARAMETER ModuleName
        The name of the PowerShell module to install and import.

    .EXAMPLE
        Install-PSModule -Name "PSWindowsUpdate"
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory)]
        [ValidateNotNullOrEmpty()]
        [string]$Name
    )

    try {
        if (-not (Get-Module -Name $Name -ListAvailable -ErrorAction SilentlyContinue)) {
            if (-not $PSCmdlet.ShouldProcess($Name, "Install PowerShell module")) {
                return
            }

            Write-Verbose "Installing PowerShell module: $Name"

            Install-PSResource `
                -Name $Name `
                -Scope CurrentUser `
                -Repository PSGallery `
                -TrustRepository `
                -ErrorAction Stop
        }

        Import-Module -Name $Name -Global -ErrorAction Stop
        Write-Verbose "Module '$Name' is installed and imported."
    } catch {
        throw "Failed to install or import PowerShell module '$Name'. Error: $_"
    }
}
