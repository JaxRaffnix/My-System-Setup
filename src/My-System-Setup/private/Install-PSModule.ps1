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
        Install-Module -ModuleName "PSWindowsUpdate"
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory)]
        [ValidateNotNullOrEmpty()]
        [string]$Name
    )

    if (Get-Module -Name $Name -ListAvailable -ErrorAction SilentlyContinue) {
        Write-Verbose "Module '$Name' is already installed."
        return
    }

    if ($PSCmdlet.ShouldProcess($Name, "Install PowerShell module")) {
        try {
            Write-Verbose "Installing PowerShell module: $Name"

            Install-Module `
                -Name $Name `
                -Scope CurrentUser `
                -AllowClobber `
                -ErrorAction Stop

            Import-Module `
                -Name $Name `
                -Scope Global `
                -ErrorAction Stop

            Write-Verbose "Module '$Name' installed and imported successfully."
        }
        catch {
            throw "Failed to install or import PowerShell module '$Name'. Error: $_"
        }
    }
}
