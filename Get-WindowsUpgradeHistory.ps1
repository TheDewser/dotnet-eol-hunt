# Feature upgrades rewrite install dates. Check before trusting "Installed On".
Get-ChildItem 'HKLM:\SYSTEM\Setup' | Where-Object PSChildName -like 'Source OS*' |
  Select-Object PSChildName
(Get-CimInstance Win32_OperatingSystem).InstallDate
