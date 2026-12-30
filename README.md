# dotnet-eol-hunt

Collection of PS scripts to identify usage of .NET frameworks and runtimes.

| File | Question it answers |
|---|---|
| Get-DotNetInstallInventory.ps1 | What is installed and registered? |
| Find-DotNetRuntimeDeclarations.ps1 | Which apps declare an old runtime? |
| Get-DotNetRuntimeInUse.ps1 | What has one loaded right now? (run elevated) |
| Get-DotNetFailureEvents.ps1 | What broke after removal? |
| Get-WindowsUpgradeHistory.ps1 | Can I trust the install date? |
| Test-LenovoHecRemoval.ps1 | Did the Lenovo HEC Agent stay gone? |
| defender-dotnet-image-loads.kql | What loads old runtimes across a fleet? |

Not all of these versions have been run yet: some were edited for reuse.

Scripts only report. They do not uninstall or change anything.
Provided as is. Test before running across a fleet.

To scan another drive: `.\Find-DotNetRuntimeDeclarations.ps1 -Roots "C:\Program Files","D:\"`
