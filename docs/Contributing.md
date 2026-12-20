# Contributing

## developer style guide

[powershell style guide](https://github.com/PoshCode/PowerShellPracticeAndStyle)

always use cmdletbinding and support whatif process.

every public function should have a full help string.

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


## Update Project

psm1 file exports all functions under the public folder. this requires only one public function per file and the function name must match the file name.
the psd1 file also contains a list exported functions. it is created/updated automatically by the buildhelpers `Set-ModuleFunction`.

> [!Note]
> Before running any files downloaded from the internet, set your PowerShell execution policy:
> ```powershell
> Set-ExecutionPolicy RemoteSigned -Scope CurrentUser
> `

psd1 file is the source of truth for version.

```powershell
Install-PSResource BuildHelpers
Import-Module BuildHelpers

cd src/
Set-BuildEnvironment
Get-Item ENV:BH* #  check output

Set-ModuleFunction # update function export in module manifest.

Step-ModuleVersion -Path ".\My-System-Setup\My-System-Setup.psd1" -By Major # or Minor or Patch or Major
```