function Install-PSModules {
    [CmdletBinding(SupportsShouldProcess)]
        param (
        [Parameter(Mandatory)]
        [string]$configPath
    )

    Install-PSModule -Name "powershell-yaml"

    try {
        $yamlContent = Get-Content -Path $configPath -Raw | ConvertFrom-Yaml
    } catch {
        throw "Failed to load YAML file '$configPath': $_"
    }

    $modules = ConvertFrom-Yaml $yamlContent
    foreach ($module in $modules.modules) {
        if ($PSCmdlet.ShouldProcess($module.Name, "Install PowerShell module")) {
            Write-Verbose "Installing PowerShell module '$($module.Name)'..."
            try {
                Install-PSModule -Name $module.Name
                Write-Verbose "Successfully installed '$($module.Name)'."
            } catch {
                Write-Error "Failed to install '$($module.Name)': $_"
            }
        }
    }

}