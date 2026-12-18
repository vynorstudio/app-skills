# Instala as skills deste repositorio no Claude Code e no Codex (Windows/PowerShell).
# Uso: .\install.ps1
$ErrorActionPreference = 'Stop'
$src = Join-Path $PSScriptRoot 'skills'
foreach ($dest in @("$HOME\.claude\skills", "$HOME\.codex\skills")) {
  New-Item -ItemType Directory -Force $dest | Out-Null
  Get-ChildItem $src -Directory | ForEach-Object {
    Copy-Item $_.FullName (Join-Path $dest $_.Name) -Recurse -Force
    Write-Host "OK $($_.Name) -> $dest"
  }
}
