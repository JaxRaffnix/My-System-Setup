function Invoke-Diagnostics {
    <#
    .SYNOPSIS
    Runs a suite of system and storage diagnostics.

    .DESCRIPTION
    Executes system health, storage, and cleanup scripts located in a diagnostics folder.
    Each category (System, Storage, Cleanup) corresponds to a separate script file.

    .PARAMETER System
    Runs system diagnostics (system.ps1).

    .PARAMETER Storage
    Runs storage diagnostics (storage.ps1).

    .PARAMETER Cleanup
    Runs cleanup tasks (cleanup.ps1).

    .PARAMETER All
    Runs all categories.

    .PARAMETER ConfigPath
    Path to the diagnostics folder containing the scripts.
    #>

    [CmdletBinding()]
    param (
        [switch]$System,
        [switch]$Storage,
        [switch]$Cleanup,
        [switch]$All,

        [string]$ConfigPath = "$PSScriptRoot/../scripts/"
    )

    # Expand group switches
    if ($All) {
        $System = $true
        $Storage = $true
        $Cleanup = $true
    }

    if (-not ($System -or $Storage -or $Cleanup)) {
        throw "No diagnostic category selected. Use -System, -Storage, -Cleanup or -All."
    }
    if (-not (Test-Path $ConfigPath)) {
        throw "Diagnostics configuration folder not found: $ConfigPath"
    }

    Install-App -Name "gerardog.gsudo"
    gsudo cache on | Out-Null

    Install-PSModule -Name "PSWindowsUpdate"

    $categories = @{}
    if ($System)  { $categories['System']  = 'system.ps1' }
    if ($Storage) { $categories['Storage'] = 'storage.ps1' }
    if ($Cleanup) { $categories['Cleanup'] = 'cleanup.ps1' }

    Write-Verbose "Running diagnostic categories: $($categories.Keys -join ', ')"

    foreach ($category in $categories.Keys) {
        try {
            Write-Host "`n=== Running Category '$category' ===" -ForegroundColor Cyan

            $scriptPath = Join-Path $ConfigPath $categories[$category]
            if (-not (Test-Path $scriptPath)) {
                Throw "[$category] script not found: $scriptPath"
            }

            $ProgressPreference = 'Continue'    # added to ensure progress bar is shown during updates
            & $scriptPath

        } catch {
            Write-Error "[$category] failed: $($_.Exception.Message)"
        } finally {
            $ProgressPreference = 'SilentlyContinue'  # reset to default
        }
    }
}
