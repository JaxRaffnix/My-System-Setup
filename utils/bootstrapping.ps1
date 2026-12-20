Set-ExecutionPolicy RemoteSigned -Scope CurrentUser

Set-PSRepository -Name "PSGallery" -InstallationPolicy Trusted

Install-PSResource -Name Refresh-EnvironmentVariables