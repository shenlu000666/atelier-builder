<#
.SYNOPSIS
  Atelier Builder — Universal Agent Skill Installer (Windows PowerShell)

.EXAMPLE
  .\scripts\install.ps1 -Target "C:\path\to\project" -Agent all -Preset indie-mvp
  .\scripts\install.ps1 -Global -Agent claude
#>
param(
  [string]$Target = (Get-Location).Path,
  [ValidateSet("all", "antigravity", "claude", "cursor", "codex")]
  [string]$Agent = "all",
  [switch]$Global,
  [ValidateSet("", "indie-mvp", "production-saas", "open-source-lib", "brownfield-refactor")]
  [string]$Preset = ""
)

$ErrorActionPreference = "Stop"
$RepoRoot = Split-Path -Parent $PSScriptRoot

function Copy-Skills([string]$Destination) {
  New-Item -ItemType Directory -Force -Path $Destination | Out-Null
  Copy-Item -Path "$RepoRoot\skills\*" -Destination $Destination -Recurse -Force
  Write-Host "  [OK] Installed skills -> $Destination" -ForegroundColor Green
}

Write-Host "Installing Atelier Builder (Agent=$Agent, Global=$Global)..." -ForegroundColor Cyan

if ($Global) {
  if ($Agent -in @("all", "antigravity")) { Copy-Skills "$HOME\.gemini\antigravity\skills" }
  if ($Agent -in @("all", "claude"))      { Copy-Skills "$HOME\.claude\skills" }
  if ($Agent -in @("all", "codex"))       { Copy-Skills "$HOME\.codex\skills" }
} else {
  New-Item -ItemType Directory -Force -Path $Target | Out-Null
  if ($Agent -in @("all", "antigravity")) { Copy-Skills "$Target\.agent\skills" }
  if ($Agent -in @("all", "claude"))      { Copy-Skills "$Target\.claude\skills" }
  if ($Agent -in @("all", "codex"))       { Copy-Skills "$Target\.codex\skills" }
  if ($Agent -in @("all", "cursor")) {
    $CursorRules = "$Target\.cursor\rules"
    New-Item -ItemType Directory -Force -Path $CursorRules | Out-Null
    Copy-Item -Path "$RepoRoot\.cursor\rules\atelier-builder.mdc" -Destination "$CursorRules\atelier-builder.mdc" -Force
    Write-Host "  [OK] Installed Cursor rule -> $CursorRules\atelier-builder.mdc" -ForegroundColor Green
  }
  if (-not (Test-Path "$Target\AGENTS.md")) {
    Copy-Item -Path "$RepoRoot\AGENTS.md" -Destination "$Target\AGENTS.md" -Force
    Write-Host "  [OK] Copied AGENTS.md -> $Target\AGENTS.md" -ForegroundColor Green
  }
}

if ($Preset -ne "") {
  $PresetFile = "$RepoRoot\presets\$Preset.BUILDER.md"
  Copy-Item -Path $PresetFile -Destination "$Target\BUILDER.md" -Force
  Write-Host "  [OK] Applied preset '$Preset' -> $Target\BUILDER.md" -ForegroundColor Green
}

Write-Host "Done! Atelier Builder is ready." -ForegroundColor Cyan
