# Lists apps whose runtimeconfig.json declares a .NET major version below -BelowMajor.
# Misses single-file apps and anything outside -Roots.
param(
  [string[]]$Roots = @("C:\Program Files", "C:\Program Files (x86)", $env:ProgramData, $env:LOCALAPPDATA),
  [int]$BelowMajor = 10
)

Get-ChildItem $Roots -Filter *.runtimeconfig.json -Recurse -File -ErrorAction SilentlyContinue | ForEach-Object {
  $file = $_.FullName
  $o = (Get-Content $file -Raw | ConvertFrom-Json).runtimeOptions
  @($o.framework) + @($o.frameworks) |
    Where-Object { $_.version -and [int]$_.version.Split('.')[0] -lt $BelowMajor } |
    ForEach-Object { [pscustomobject]@{Framework=$_.name; Version=$_.version; App=$file} }
} | Format-Table -AutoSize -Wrap
