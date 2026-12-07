try {
    Import-Module Microsoft.PowerShell.PSResourceGet -Global
}
catch {
    Install-Module Microsoft.PowerShell.PSResourceGet -AllowPrerelease -Force
    Import-Module Microsoft.PowerShell.PSResourceGet -Global
}

. (Join-Path $PSScriptRoot "Get-NugetCredentials.ps1")
. (Join-Path $PSScriptRoot "Initialize-NuGetFeed.ps1")
. (Join-Path $PSScriptRoot "Register-PSRepositoryV3.ps1")
. (Join-Path $PSScriptRoot "Unregister-PsRepositoryV3.ps1")
. (Join-Path $PSScriptRoot "Publish-PsModule.ps1")
. (Join-Path $PSScriptRoot "Install-PsModule.ps1")
. (Join-Path $PSScriptRoot "Import-PsModule.ps1")
