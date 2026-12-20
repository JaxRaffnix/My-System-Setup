function Remove-BrokenPaths {

    [CmdletBinding(SupportsShouldProcess)]
    param(
        [switch]$VerboseOutput
    )

    $Scopes = @("User", "Machine")

    foreach ($scope in $Scopes) {

        Write-Host "`nProcessing $scope PATH..." -ForegroundColor Cyan

        $CurrentPath = [Environment]::GetEnvironmentVariable("Path", $scope)
        if (-not $CurrentPath) {
            Write-Verbose "$scope PATH is empty. Skipping."
            continue
        }

        $PathEntries = $CurrentPath -split ';'
        $CleanedEntries = [System.Collections.Generic.List[string]]::new()
        $RemovedCount = 0

        # Case-insensitive HashSet for deduplication
        $PathSet = [System.Collections.Generic.HashSet[string]]::new([StringComparer]::OrdinalIgnoreCase)

        foreach ($entry in $PathEntries) {

            if (-not $entry.Trim()) { continue }

            $expanded = [Environment]::ExpandEnvironmentVariables($entry)

            if (Test-Path $expanded) {
                $resolved = (Resolve-Path -LiteralPath $expanded -ErrorAction SilentlyContinue)?.Path
                $normalized = ($resolved ?? $expanded).TrimEnd('\')

                if ($PathSet.Add($normalized)) {
                    $CleanedEntries.Add($normalized)
                    if ($VerboseOutput) { Write-Verbose "Keeping: $normalized" }
                }
            }
            else {
                Write-Warning "Removing broken path: $expanded"
                $RemovedCount++
            }
        }

        if ($RemovedCount -eq 0) {
            Write-Host "No broken PATH entries found in $scope PATH."
            continue
        }

        $NewPath = ($CleanedEntries -join ';')

        if ($PSCmdlet.ShouldProcess("$scope PATH", "Remove $RemovedCount broken entries")) {
            [Environment]::SetEnvironmentVariable("Path", $NewPath, $scope)
            Write-Host "Removed $RemovedCount broken entries from $scope PATH."
        }
    }
    Write-Host "PATH cleaned successfully. Restart terminal to apply changes." -ForegroundColor Green
}



# CLEANUP TASKS

# Remove Broken Shortcuts
Write-Host "Removing Broken Shortcuts..." -ForegroundColor Yellow
$Paths = @(
    "$env:USERPROFILE\Desktop",
    "$env:PUBLIC\Desktop",
    "$env:APPDATA\Microsoft\Windows\Start Menu",
    "$env:ProgramData\Microsoft\Windows\Start Menu"
)
Remove-UnwantedShortcuts -Paths $Paths -RemoveBroken

# Disk Cleanup
Write-Host "Running Disk Cleanup..." -ForegroundColor Yellow
cleanmgr /sagerun:1 /autoclean

# Clear Temp and Cache
Write-Host "Clearing Temporary Files and Cache..." -ForegroundColor Yellow
Remove-Item "$env:TEMP\*" -Recurse -Force -ErrorAction SilentlyContinue
Remove-Item "$env:LOCALAPPDATA\Microsoft\Windows\INetCache\*" -Recurse -Force -ErrorAction SilentlyContinue

# clear broken path environment variables
Write-Host "Removing Broken Path Environment Variables..." -ForegroundColor Yellow
Remove-BrokenPaths

# Empty Recycle Bin
Write-Host "Emptying Recycle Bin..." -ForegroundColor Yellow
Clear-RecycleBin -Force -ErrorAction SilentlyContinue