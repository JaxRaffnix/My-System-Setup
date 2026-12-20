function Set-Profile {
    # sets a permament ennv variable. other mss functions will use this to find the profile and retrieve relevant settings.

    [CmdletBinding(SupportsShouldProcess)]
    param (
        $Path
    )

    if (-not (Test-Path $Path)) {
        throw "The specified path '$Path' does not exist."
    }

    # TODO: export the path as a env variable. the other public functions should use this env var with possible override arguemnt

    if ($PSCmdlet.ShouldProcess($Path, "Set MSS profile path")) {
        [Environment]::SetEnvironmentVariable("MSS_PROFILE", $Path, [System.EnvironmentVariableTarget]::User)
        $env:MSS_PROFILE = $Path
        Write-Verbose "MSS profile path set to '$Path'."
    }
}