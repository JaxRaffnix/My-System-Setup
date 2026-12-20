function Set-MSSProfile {
    [CmdletBinding(SupportsShouldProcess)]
    param (
        $Path
    )

    if (-not (Test-Path $Path)) {
        throw "The specified path '$Path' does not exist."
    }

    # TODO: export the path as a env variable. the other public functions should use this env var with possible override arguemnt

}