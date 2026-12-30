# Running processes that currently have a .NET 6 or 8 shared runtime loaded. Run elevated.
Get-Process | Where-Object { $_.Modules.FileName -match '\\dotnet\\shared\\[^\\]+\\[68]\.' } |
  Select-Object Name, Id, Path
