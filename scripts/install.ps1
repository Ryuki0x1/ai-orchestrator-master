[CmdletBinding()]
param(
    [string]$TargetDir = (Get-Location).Path,
    [switch]$Global,
    [switch]$Force,
    [switch]$LinkCodex,
    [switch]$LinkGemini,
    [switch]$LinkClaude
)

$ErrorActionPreference = 'Stop'

$RepoRoot = Split-Path -Parent $PSScriptRoot
$SourceSkills = Join-Path $RepoRoot 'skills'
if (-not (Test-Path -LiteralPath $SourceSkills)) {
    $SourceSkills = Join-Path $RepoRoot '.agents\skills'
}
$SourceTemplates = Join-Path $RepoRoot 'templates\.t3'
$SourceAgentsMd = Join-Path $RepoRoot 'AGENTS.md'

if (-not (Test-Path -LiteralPath $SourceSkills)) {
    throw "Source skills directory not found: $SourceSkills"
}

function Copy-SkillFolders {
    param(
        [string]$FromRoot,
        [string]$ToRoot,
        [switch]$OverwriteExisting
    )
    if (-not (Test-Path -LiteralPath $ToRoot)) {
        New-Item -ItemType Directory -Path $ToRoot -Force | Out-Null
    }
    $skillDirs = Get-ChildItem -LiteralPath $FromRoot -Directory
    foreach ($dir in $skillDirs) {
        $dest = Join-Path $ToRoot $dir.Name
        if ((Test-Path -LiteralPath $dest) -and (-not $OverwriteExisting)) {
            Write-Output "SKIP existing skill (use -Force to overwrite): $dest"
            continue
        }
        if (Test-Path -LiteralPath $dest) {
            Remove-Item -LiteralPath $dest -Recurse -Force
        }
        Copy-Item -LiteralPath $dir.FullName -Destination $dest -Recurse -Force
        Write-Output "INSTALLED skill: $($dir.Name) -> $dest"
    }
}

function Copy-TreeSafe {
    param(
        [string]$FromRoot,
        [string]$ToRoot,
        [string[]]$PreserveIfExists,
        [switch]$OverwriteExisting
    )
    if (-not (Test-Path -LiteralPath $ToRoot)) {
        New-Item -ItemType Directory -Path $ToRoot -Force | Out-Null
    }
    $items = Get-ChildItem -LiteralPath $FromRoot -Recurse -File
    foreach ($item in $items) {
        $rel = $item.FullName.Substring($FromRoot.Length).TrimStart('\', '/')
        $dest = Join-Path $ToRoot $rel
        $destDir = Split-Path -Parent $dest
        if (-not (Test-Path -LiteralPath $destDir)) {
            New-Item -ItemType Directory -Path $destDir -Force | Out-Null
        }
        $exists = Test-Path -LiteralPath $dest
        $isProtected = $false
        foreach ($p in $PreserveIfExists) {
            if ($rel -ieq $p) { $isProtected = $true; break }
        }
        if ($exists -and ($isProtected -or (-not $OverwriteExisting))) {
            Write-Output "KEEP existing file: $dest"
            continue
        }
        Copy-Item -LiteralPath $item.FullName -Destination $dest -Force
        Write-Output "COPIED template: $rel -> $dest"
    }
}

if ($Global) {
    $globalAgentsSkills = Join-Path $env:USERPROFILE '.agents\skills'
    Copy-SkillFolders -FromRoot $SourceSkills -ToRoot $globalAgentsSkills -OverwriteExisting:$Force

    if ($LinkCodex) {
        $codexSkills = Join-Path $env:USERPROFILE '.codex\skills'
        Copy-SkillFolders -FromRoot $SourceSkills -ToRoot $codexSkills -OverwriteExisting:$Force
    }
    if ($LinkGemini) {
        $geminiSkills = Join-Path $env:USERPROFILE '.gemini\config\skills'
        Copy-SkillFolders -FromRoot $SourceSkills -ToRoot $geminiSkills -OverwriteExisting:$Force
    }
    if ($LinkClaude) {
        $claudeSkills = Join-Path $env:USERPROFILE '.claude\skills'
        Copy-SkillFolders -FromRoot $SourceSkills -ToRoot $claudeSkills -OverwriteExisting:$Force
    }
    Write-Output "Global installation complete. To scaffold .t3/ in a project, re-run without -Global inside that repo."
    exit 0
}

if (-not (Test-Path -LiteralPath $TargetDir)) {
    New-Item -ItemType Directory -Path $TargetDir -Force | Out-Null
}
$ResolvedTarget = (Resolve-Path -LiteralPath $TargetDir).Path

$destSkills = Join-Path $ResolvedTarget '.agents\skills'
Copy-SkillFolders -FromRoot $SourceSkills -ToRoot $destSkills -OverwriteExisting:$Force

if ($LinkClaude) {
    $destClaudeSkills = Join-Path $ResolvedTarget '.claude\skills'
    Copy-SkillFolders -FromRoot $SourceSkills -ToRoot $destClaudeSkills -OverwriteExisting:$Force
}

if (Test-Path -LiteralPath $SourceTemplates) {
    $destT3 = Join-Path $ResolvedTarget '.t3'
    Copy-TreeSafe -FromRoot $SourceTemplates -ToRoot $destT3 -PreserveIfExists @('HANDOFF.md', 'ORCHESTRATOR_CONFIG.md', 'PROJECT_READINESS.md', 'handoffs/REVIEWS.md', 'handoffs\REVIEWS.md') -OverwriteExisting:$Force
}

if (Test-Path -LiteralPath $SourceAgentsMd) {
    $destAgents = Join-Path $ResolvedTarget 'AGENTS.md'
    if ((Test-Path -LiteralPath $destAgents) -and (-not $Force)) {
        Write-Output "KEEP existing AGENTS.md: $destAgents"
    } else {
        Copy-Item -LiteralPath $SourceAgentsMd -Destination $destAgents -Force
        Write-Output "COPIED AGENTS.md -> $destAgents"
    }
}

Write-Output "Project-local installation complete at: $ResolvedTarget"
