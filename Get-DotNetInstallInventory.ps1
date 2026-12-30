# Runtimes, SDKs and uninstall registrations. SystemComponent = 1 is hidden from the Apps list.
dotnet --list-runtimes
dotnet --list-sdks

$keys = 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*',
        'HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*'

Get-ItemProperty $keys |
  Where-Object DisplayName -match '\.NET|Windows Desktop Runtime' |
  Sort-Object DisplayName |
  Format-Table DisplayName, DisplayVersion, SystemComponent -AutoSize -Wrap

# Detail for the visible Desktop Runtime entries
Get-ItemProperty $keys |
  Where-Object { $_.DisplayName -match 'Desktop Runtime' -and $_.SystemComponent -ne 1 } |
  Format-List DisplayName, Publisher, InstallDate, NoRemove, ParentKeyName, UninstallString, PSPath
