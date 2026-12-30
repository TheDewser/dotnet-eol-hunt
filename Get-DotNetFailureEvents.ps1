# Recent .NET launch failures and installer activity in the Application log.
param([int]$Hours = 3)

Get-WinEvent -FilterHashtable @{LogName='Application'; StartTime=(Get-Date).AddHours(-$Hours)} |
  Where-Object ProviderName -match '\.NET Runtime|MsiInstaller|Application Error' |
  Format-List TimeCreated, ProviderName, Message
