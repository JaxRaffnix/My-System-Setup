# To Dos

- add tests with pester
- should the config files be stored in a more user accessible location for upating it, e.g., `Documents\MySystemSetup`? Probably not, because I'm the only intended user and i want to keep my config up to date in the repo.
- Ensure C compiler works with installed Strawberry
- invoke diagnostics can only either display live console output and log to file, or dont write every new progress bar line. not both
- add to path: `C:\Users\Jax\AppData\Local\Python\bin`
- script system: startup apps shows all apps, even the ones that are disabled. add a filter.

- add docker, pandoc to winget.
- in system setup: Enable Windows Update->Advanced Options->Receive updates for other Microsoft Products.
- add this as a script for vs code context menu: [text](https://stackoverflow.com/questions/75273110/add-open-with-visual-studio-code-shortcut-to-right-click-menu)


TODO: Every function should infer its config file from a known profile root and a standard filename (e.g., apps.json, git.gitconfig), and only accept -ConfigPath as an optional override. Active profile: Set once per session/run via Use-SetupProfile -Name JaxRaffnix (stored in a module-scoped variable $script:ActiveProfilePath, or an env var like $env:SYSTEMSETUP_PROFILE).

Repo/user default fallback: If no profile was explicitly set, fall back to a default location (e.g., $PSScriptRoot\..\..\profiles\JaxRaffnix during dev, or ~/.config/SystemSetup/JaxRaffnix when packaged).


find out about PSResourceGet

PSScriptAnalyzer, Pester, CompletionPredictor, ugit

check out invoke-build ro package the module. or ModuleBuilder

remove nuget if possible