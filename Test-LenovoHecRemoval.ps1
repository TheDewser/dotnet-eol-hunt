# After removing Lenovo HEC Agent and rebooting: expect nothing HEC/Freestyle, False, and no old runtimes.
Get-Service | Where-Object DisplayName -match 'Lenovo|HEC'
Get-ScheduledTask | Where-Object { $_.TaskPath -match 'Lenovo' -or $_.TaskName -match 'HEC|Freestyle' }
Test-Path 'C:\Program Files\Lenovo\HEC'
dotnet --list-runtimes
