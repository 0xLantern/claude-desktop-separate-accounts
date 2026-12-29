<#
Adds a shortcut that opens Claude Desktop with its own data folder, so a second
account stays signed in next to the first.

  .\windows.ps1                       adds "Claude - Account 2"
  .\windows.ps1 -Name Work            adds "Claude - Work"
  .\windows.ps1 -Name Work -Remove    removes that shortcut, keeps its data
#>
param(
  [ValidatePattern('^[A-Za-z0-9]+([ _-][A-Za-z0-9]+)*\z')]
  [string]$Name = 'Account 2',
  [switch]$Remove
)
$ErrorActionPreference = 'Stop'

# Not under AppData: Windows keeps a packaged app's files there in a private
# copy, which is deleted when the app is uninstalled.
$folder = Join-Path $env:USERPROFILE "ClaudeProfiles\$Name"
$arguments = "--user-data-dir=`"$folder`""

$shell = New-Object -ComObject WScript.Shell
$links = 'Desktop', 'Programs' | ForEach-Object {
  $shell.CreateShortcut((Join-Path ([Environment]::GetFolderPath($_)) "Claude - $Name.lnk"))
}

# Never replace or delete a shortcut that opens a different profile.
foreach ($link in $links) {
  if ((Test-Path -LiteralPath $link.FullName) -and $link.Arguments -ne $arguments) {
    throw "'$($link.FullName)' already exists and was not made by this script. Pick another -Name."
  }
}

if ($Remove) {
  $links.FullName | Where-Object { Test-Path -LiteralPath $_ } | Remove-Item
  "Removed the 'Claude - $Name' shortcuts."
  if (Test-Path -LiteralPath $folder) { "Its data is still in $folder. Delete that folder yourself if you no longer need it." }
  return
}

# The alias keeps its path when the app updates. The last one is the older installer.
$app = @(
  "$env:LOCALAPPDATA\Microsoft\WindowsApps\claude-desktop.exe"
  "$env:LOCALAPPDATA\Microsoft\WindowsApps\claude-desktop-msstore.exe"
  "$env:LOCALAPPDATA\AnthropicClaude\claude.exe"
) | Where-Object { Test-Path -LiteralPath $_ } | Select-Object -First 1
if (-not $app) { throw 'Claude Desktop was not found. Install it from https://claude.ai/download first.' }

New-Item -ItemType Directory -Force -Path $folder | Out-Null
foreach ($link in $links) {
  $link.TargetPath = $app
  $link.Arguments = $arguments
  $link.Save()
}
"Added 'Claude - $Name' to your desktop and Start menu. Open it and sign in with the other account."
