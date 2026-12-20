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

MSS requires PowerShell 7.4 or later and WinGet. PowerShell 7.4 includes PSResourceGet, which MSS uses to install PowerShell dependencies without the NuGet PackageManagement provider.

> [!Note]
> Before running any files downloaded from the internet, set your PowerShell execution policy:
> ```powershell
> Set-ExecutionPolicy RemoteSigned -Scope CurrentUser
> `

Run these commands in a PowerShell terminal:

```powershell
& .utils\bootstrapping.ps1
```

MSS installs feature-specific PowerShell modules and WinGet applications on demand.

## Installation

Clone [My System Setup](https://github.com/JaxRaffnix/My-System-Setup)
```bash
git clone https://github.com/JaxRaffnix/My-System-Setup.git
cd My-System-Setup
```

From its directory, run:
```powershell
Import-Module .\src\My-System-Setup\My-System-Setup.psd1 -Force
```

## Usage

```powershell
Set-MSSProfile -Path ".\profiles\JaxRaffnix"
Install-Apps
Install-PSModules
Install-Repositories
New-UserFolders

Update-System -All
Invoke-Diagnostics -All
```

or

```powershell
Set-MSSProfile -Path ".\profiles\Games"
Install-Apps
```

## Addiotional notes

### Unsure

- Ebook reader `aquile` ID: `9P08T4JLTQNK`.

### Known Issues

- Some App IDs are strings, not descriptive names (e.g., WhatsApp `9NKSQGP7F2NH`).
- Python modules in the gloabl env should be handeld better, eg pip-review, uv, etc.
