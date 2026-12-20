function Install-Apps {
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

    $apps = ConvertFrom-Yaml $yamlContent
    foreach ($category in $apps.PSObject.Properties.Name) {
        Write-Verbose "Installing applications for category: $category"
        foreach ($app in $apps.$category) {
            if ($PSCmdlet.ShouldProcess($app, "Install application")) {
                Write-Verbose "Installing application '$app'..."
                try {
                    Install-App -AppId $app
                    Write-Verbose "Successfully installed '$app'."
                } catch {
                    Write-Error "Failed to install '$app': $_"
                }
            }
        }
    }

}