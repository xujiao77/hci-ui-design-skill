<#
.SYNOPSIS
    Install the hci-ui-design Agent Skill for Claude Code and/or OpenAI Codex on Windows.

.EXAMPLE
    .\scripts\install.ps1
    .\scripts\install.ps1 -Target claude -Scope global
    .\scripts\install.ps1 -Target codex -Scope project -ProjectDir "D:\my-app"
#>
param(
    [ValidateSet("claude", "codex", "antigravity", "all")]
    [string]$Target = "all",

    [ValidateSet("global", "project")]
    [string]$Scope = "global",

    [string]$ProjectDir = (Get-Location).Path
)

$ErrorActionPreference = "Stop"
$SkillName = "hci-ui-design"
$RepoRoot = Split-Path -Parent $PSScriptRoot
$SrcDir = Join-Path $RepoRoot "skills\$SkillName"

if (-not (Test-Path (Join-Path $SrcDir "SKILL.md"))) {
    throw "Skill source not found at $SrcDir"
}

function Copy-SkillTo {
    param([string]$Destination)
    $parent = Split-Path -Parent $Destination
    if (-not (Test-Path $parent)) {
        New-Item -ItemType Directory -Path $parent -Force | Out-Null
    }
    if (Test-Path $Destination) {
        Remove-Item -Recurse -Force $Destination
    }
    Copy-Item -Recurse -Force -Path $SrcDir -Destination $Destination
    Write-Host "Installed $SkillName -> $Destination" -ForegroundColor Green
}

if ($Target -eq "claude" -or $Target -eq "all") {
    $dest = if ($Scope -eq "global") {
        Join-Path $HOME ".claude\skills\$SkillName"
    } else {
        Join-Path $ProjectDir ".claude\skills\$SkillName"
    }
    Copy-SkillTo -Destination $dest
}

if ($Target -eq "codex" -or $Target -eq "all") {
    $dest = if ($Scope -eq "global") {
        Join-Path $HOME ".codex\skills\$SkillName"
    } else {
        Join-Path $ProjectDir ".agents\skills\$SkillName"
    }
    Copy-SkillTo -Destination $dest
}

if ($Target -eq "antigravity" -or $Target -eq "all") {
    $dest = if ($Scope -eq "global") {
        Join-Path $HOME ".gemini\config\skills\$SkillName"
    } else {
        Join-Path $ProjectDir ".agents\skills\$SkillName"
    }
    Copy-SkillTo -Destination $dest
}

Write-Host "Done! Open a new session in Claude Code, OpenAI Codex, or Antigravity to use $SkillName." -ForegroundColor Cyan
