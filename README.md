# My System Setup

**My System Setup (MSS)** is a PowerShell tool to simplify the setup, configuration, and maintenance of a Windows systems.

It
- installs winget applications
- installs Powershell modules,
- creates user folders with desktop shortcuts and Quick Access pins,
- clones git repositories,
- runs system diagnostics, cleanup and health checks,
- provides git utilities to amend the last commit and optionally push,
- provides a single command to update Windows Version, Apps, Powershell modules and Python packages, and NVIDA drivers

## Requirements

> [!Note]
> Before running any files downloaded from the internet, set your PowerShell execution policy:
> ```powershell
> Set-ExecutionPolicy RemoteSigned -Scope CurrentUser
> ```

MSS is provided as a PowerShell module but is not hosted on a Powerhsell gallery. it can be installed with the help of the [PowerShell ModuleTools](https://github.com/JaxRaffnix/Powershell-ModuleTools) project.

1. Download [Powershell ModuleTools](https://github.com/JaxRaffnix/Powershell-ModuleTools).
2. Run its installer:
    ```bash
    .\self-installer.ps1.
    ```
3. Install some additional dependencies:
    ```powershell
    Set-PSRepository -Name "PSGallery" -InstallationPolicy Trusted

    if (-not (Get-PackageProvider -Name NuGet -ErrorAction SilentlyContinue)) {
        Write-Warning "Installing NuGet Package Provider ..."
        gsudo Install-PackageProvider -Name NuGet -Force
    }

    Install-Script Refresh-EnvironmentVariables -Force

    Install-Module BuildHelpers
    Import-Module BuildHelpers
    ```

## Installation

Clone [My System Setup](https://github.com/JaxRaffnix/My-System-Setup)
```bash
git clone https://github.com/JaxRaffnix/My-System-Setup.git
cd My-System-Setup
```

From its directory, run:
```powershell
Install-FromDev .
```

## Usage

```powershell
Set-MSSProfile -Path "C:\Users\Jax\Coding\My-System-Setup\profiles\JaxRaffnix"
Install-Apps
Install-PSModules
Install-Repositories
New-UserFolders

Update-System -All
Invoke-Diagnostics -All
```

or

```powershell
Set-MSSProfile -Path "C:\Users\Jax\Coding\My-System-Setup\profiles\Games"
Install-Apps
```

## Addiotional notes

### Unsure

- Ebook reader `aquile` ID: `9P08T4JLTQNK`.
- pdf24 creator maybe to core category?

### Known Issues

- Some App IDs are strings, not descriptive names (e.g., WhatsApp `9NKSQGP7F2NH`).
- Python modules in the gloabl env should be handeld better, eg pip-review, uv, etc.

### developer style guide

[powershell style guide](https://github.com/PoshCode/PowerShellPracticeAndStyle)

always use cmdletbinding and support whatif process.

### standard logging output

- success message at the end of public functions in green. can inlcude a VERY brief summary.
- if encountering an error: throw an execption. error message should explain the problem and possible fix. show relevant parameter values in error message
- every error designed by my function is a throw. so if we want a non terminating error, use try-catch around it in the calling function. in that case, use write-error to display the error message.
- because powershell has a many bad error messages, guard imprtant lines in a try-catch so taht we can throw our own, more readable error message.
- take care to manaully set ErrorAction preference as a function argument. use this together with try.catch blocks for intended behavior.
- verbose messages before every relevant step. try not to repeat information when calling e.g. an internal function which displays the same verbose message.
- for important user information that might require action, use warnings. can contain information about a problem that might be recoverable.
- for general information, status update, use write-host.
  - if a command has multipple steps, use cyan color for to indicate the step as a heading.
- keep log messages short and concise. no need for timestamps, or writing every possible setting/parameter/state that has no relevance to the issue.
- dont manually specify exit codes or write them in the log message.
- dont write severity. use the default write-warning, write-error behvavior to handle it.
- if a called function shows an error, dont silence it.




