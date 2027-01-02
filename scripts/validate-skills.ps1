[CmdletBinding()]
param(
    [string]$RepoRoot = ''
)

$ErrorActionPreference = 'Stop'
if ([string]::IsNullOrWhiteSpace($RepoRoot)) {
    $RepoRoot = Split-Path -Parent $PSScriptRoot
}
$failures = New-Object System.Collections.Generic.List[string]

function Resolve-RepoPath {
    param([string]$Root, [string]$RelPath)
    $parts = $RelPath -split '[\\/]'
    $cur = $Root
    foreach ($part in $parts) {
        if ($part) { $cur = Join-Path $cur $part }
    }
    return $cur
}

Write-Output "Validating AI Orchestrator Master at: $RepoRoot"

# 1. Validate core skills, token budgets, and cross-harness loader rules (0 LLM tokens)
$skillsRoot = Resolve-RepoPath -Root $RepoRoot -RelPath '.agents/skills'
$requiredSkills = @(
    'orchestrator-master',
    'sector-research',
    'sector-design',
    'sector-engineering',
    'sector-qa-security'
)

$totalFrontmatterBytes = 0
$maxSkillBytes = 12000
$maxTotalFrontmatterBytes = 2000
$maxDescriptionChars = 1024

foreach ($skillName in $requiredSkills) {
    $skillPath = Join-Path (Join-Path $skillsRoot $skillName) 'SKILL.md'
    if (-not (Test-Path -LiteralPath $skillPath)) {
        $failures.Add("Missing required skill file: $skillPath")
        continue
    }

    $fileItem = Get-Item -LiteralPath $skillPath
    if ($fileItem.Length -gt $maxSkillBytes) {
        $failures.Add("Skill $skillName exceeds max size ($($fileItem.Length) > $maxSkillBytes bytes)")
    }

    $raw = Get-Content -LiteralPath $skillPath -Raw -Encoding UTF8
    if ($raw -notmatch '(?s)^---\r?\n(.*?)\r?\n---') {
        $failures.Add("Skill $skillName is missing valid YAML frontmatter")
        continue
    }

    $frontmatter = $matches[1]
    $totalFrontmatterBytes += $frontmatter.Length

    if ($frontmatter -notmatch '(?m)^name:\s*(.+)$') {
        $failures.Add("Skill $skillName frontmatter missing 'name'")
    } else {
        $declaredName = $matches[1].Trim()
        if ($declaredName -ne $skillName) {
            $failures.Add("Skill $skillName frontmatter name '$declaredName' does not match folder name")
        }
        if ($declaredName -notmatch '^[a-z0-9]+(-[a-z0-9]+)*$' -or $declaredName.Length -gt 64) {
            $failures.Add("Skill $skillName frontmatter name '$declaredName' violates cross-harness kebab-case/length rule")
        }
    }

    if ($frontmatter -notmatch '(?m)^description:\s*(.+)$') {
        $failures.Add("Skill $skillName frontmatter missing 'description'")
    } else {
        $desc = $matches[1].Trim()
        if ($desc.Length -gt $maxDescriptionChars) {
            $failures.Add("Skill $skillName description exceeds Codex/Copilot 1024-char limit ($($desc.Length) chars)")
        }
    }

    Write-Output ("  [SKILL OK] {0,-22} | {1,5} B | frontmatter: {2,3} B" -f $skillName, $fileItem.Length, $frontmatter.Length)
}

if ($totalFrontmatterBytes -gt $maxTotalFrontmatterBytes) {
    $failures.Add("Combined L1 frontmatter exceeds budget ($totalFrontmatterBytes > $maxTotalFrontmatterBytes bytes)")
} else {
    Write-Output ("  [BUDGET OK] Combined L1 frontmatter: {0} B (~{1} tokens) <= {2} B limit" -f $totalFrontmatterBytes, [Math]::Round($totalFrontmatterBytes / 4), $maxTotalFrontmatterBytes)
}

# 1b. Cross-harness Unicode hygiene check (bidi overrides & stealth zero-width chars in skills/)
$stealthPattern = '[\u200B-\u200D\u202A-\u202E\u2066-\u2069]'
$skillMdFiles = Get-ChildItem -LiteralPath $skillsRoot -Recurse -File -Filter '*.md'
$hygieneCount = 0
foreach ($md in $skillMdFiles) {
    $content = Get-Content -LiteralPath $md.FullName -Raw -Encoding UTF8
    if ($content -match $stealthPattern) {
        $failures.Add("Unicode hygiene violation (hidden bidi/zero-width char) in: $($md.FullName)")
    } else {
        $hygieneCount++
    }
}
Write-Output "  [HARNESS OK] Cross-harness name/description limits & Unicode hygiene passed ($hygieneCount markdown file(s))"

# 2. Validate JSON manifest
$manifestPath = Resolve-RepoPath -Root $RepoRoot -RelPath 'registry/skills.manifest.json'
if (-not (Test-Path -LiteralPath $manifestPath)) {
    $failures.Add("Missing manifest: $manifestPath")
} else {
    try {
        $manifestRaw = Get-Content -LiteralPath $manifestPath -Raw -Encoding UTF8
        $manifestObj = $manifestRaw | ConvertFrom-Json
        if (-not $manifestObj.version) {
            $failures.Add("Manifest missing 'version' field")
        }
        if (-not $manifestObj.core_orchestrator_skills -or $manifestObj.core_orchestrator_skills.Count -ne 5) {
            $failures.Add("Manifest expected 5 core_orchestrator_skills entries, found $($manifestObj.core_orchestrator_skills.Count)")
        }
        if ($manifestObj.curated_external.core_recommended.Count -gt 5) {
            $failures.Add("Manifest core_recommended exceeds anti-bloat cap of 5 (found $($manifestObj.curated_external.core_recommended.Count))")
        }
        Write-Output "  [MANIFEST OK] registry/skills.manifest.json parsed cleanly (v$($manifestObj.version), $($manifestObj.core_orchestrator_skills.Count) core / $($manifestObj.curated_external.core_recommended.Count) recommended)"
    } catch {
        $failures.Add("Invalid JSON in registry/skills.manifest.json: $($_.Exception.Message)")
    }
}

# 3. Validate required extension packs, templates, docs, and workflows
$requiredPaths = @(
    'AGENTS.md',
    'LICENSE',
    'README.md',
    'prompts/BOOTSTRAP_PROMPT.md',
    'docs/SKILLS_AUDIT.md',
    'skills/orchestrator-master/references/delivery-playbook.md',
    'skills/orchestrator-master/references/spec-driven-architecture.md',
    'skills/orchestrator-master/references/project-optimization.md',
    'skills/orchestrator-master/references/optional-tools.md',
    'skills/sector-qa-security/references/defensive-audit.md',
    'docs/DEFENSIVE_SECURITY_TOOLS.md',
    'skills/sector-research/references/skill-auditor.md',
    'packs/3d-spatial/PACK.md',
    'packs/media-diagrams/PACK.md',
    'packs/appsec-re/PACK.md',
    'templates/.t3/ORCHESTRATOR_CONFIG.md',
    'templates/.t3/HANDOFF.md',
    'templates/.t3/specs/RESEARCH_BRIEF.md',
    'templates/.t3/specs/DESIGN_SPEC.md',
    'templates/.t3/specs/ARCH_CONTRACTS.md',
    'templates/.t3/handoffs/TASK_HANDOFF_TEMPLATE.md',
    'templates/.t3/handoffs/REVIEWS.md',
    'scripts/install.ps1',
    'scripts/install.sh',
    '.github/workflows/validate.yml',
    'assets/banner-dark.svg',
    'assets/banner-light.svg',
    'assets/footer-dark.svg',
    'assets/footer-light.svg'
)

foreach ($relPath in $requiredPaths) {
    $full = Resolve-RepoPath -Root $RepoRoot -RelPath $relPath
    if (-not (Test-Path -LiteralPath $full)) {
        $failures.Add("Missing required artifact: $relPath")
    }
}
Write-Output "  [ARTIFACTS OK] Checked $($requiredPaths.Count) required files."

# 4. Validate SVG assets are well-formed XML
$svgPaths = @(
    'assets/banner-dark.svg',
    'assets/banner-light.svg',
    'assets/footer-dark.svg',
    'assets/footer-light.svg'
)
foreach ($svgRel in $svgPaths) {
    $svgFull = Resolve-RepoPath -Root $RepoRoot -RelPath $svgRel
    if (Test-Path -LiteralPath $svgFull) {
        try {
            $svgRaw = Get-Content -LiteralPath $svgFull -Raw -Encoding UTF8
            $null = [xml]$svgRaw
            Write-Output "  [SVG OK] $svgRel parsed as valid XML"
        } catch {
            $failures.Add("Invalid XML in SVG $svgRel : $($_.Exception.Message)")
        }
    }
}

# 5. Validate byte-for-byte parity between skills/ and .agents/skills/
$canonicalRoot = Resolve-RepoPath -Root $RepoRoot -RelPath 'skills'
$workspaceRoot = Resolve-RepoPath -Root $RepoRoot -RelPath '.agents/skills'
if (-not (Test-Path -LiteralPath $canonicalRoot)) {
    $failures.Add("Missing canonical skills mirror directory: skills/")
} else {
    $canonFiles = Get-ChildItem -LiteralPath $canonicalRoot -Recurse -File | Sort-Object FullName
    $workFiles = Get-ChildItem -LiteralPath $workspaceRoot -Recurse -File | Sort-Object FullName
    $canonMap = @{}
    foreach ($cf in $canonFiles) {
        $rel = ($cf.FullName.Substring($canonicalRoot.Length).TrimStart('\', '/')) -replace '\\', '/'
        $canonMap[$rel] = $cf.FullName
    }
    $workMap = @{}
    foreach ($wf in $workFiles) {
        $rel = ($wf.FullName.Substring($workspaceRoot.Length).TrimStart('\', '/')) -replace '\\', '/'
        $workMap[$rel] = $wf.FullName
    }
    $parityCount = 0
    foreach ($rel in $canonMap.Keys) {
        if (-not $workMap.ContainsKey($rel)) {
            $failures.Add("Dual-path mismatch: skills/$rel missing from .agents/skills/$rel")
            continue
        }
        $h1 = (Get-FileHash -LiteralPath $canonMap[$rel] -Algorithm SHA256).Hash
        $h2 = (Get-FileHash -LiteralPath $workMap[$rel] -Algorithm SHA256).Hash
        if ($h1 -ne $h2) {
            $failures.Add("Dual-path content drift: skills/$rel differs from .agents/skills/$rel")
        } else {
            $parityCount++
        }
    }
    foreach ($rel in $workMap.Keys) {
        if (-not $canonMap.ContainsKey($rel)) {
            $failures.Add("Dual-path mismatch: .agents/skills/$rel missing from skills/$rel")
        }
    }
    Write-Output "  [PARITY OK] skills/ <-> .agents/skills/ matched byte-for-byte ($parityCount file(s))"
}

# 6. Privacy lint across non-ignored files (skip .git, Master Prompts, .t3/local-audit)
$forbiddenPatterns = @(
    ('C:\Users\' + 'Admin'),
    ('C:/Users/' + 'Admin'),
    ('neela' + 'kanta')
)

$allFiles = Get-ChildItem -LiteralPath $RepoRoot -Recurse -File -Force | Where-Object {
    $p = $_.FullName
    ($p -notmatch '[\\/]\.git([\\/]|$)') -and
    ($p -notmatch '[\\/]Master Prompts([\\/]|$)') -and
    ($p -notmatch '[\\/]\.t3[\\/]local-audit([\\/]|$)') -and
    ($p -notmatch '[\\/]node_modules([\\/]|$)')
}

foreach ($f in $allFiles) {
    $text = Get-Content -LiteralPath $f.FullName -Raw -ErrorAction SilentlyContinue
    if ($null -eq $text) { continue }
    foreach ($pat in $forbiddenPatterns) {
        if ($text.IndexOf($pat, [System.StringComparison]::OrdinalIgnoreCase) -ge 0) {
            $failures.Add("Privacy lint violation in $($f.FullName): matched forbidden personal string")
        }
    }
}
Write-Output "  [PRIVACY OK] Scanned $($allFiles.Count) non-ignored files with zero personal leaks."

# Project installs and skills-only installs must ship the same readiness criteria.
$template = Join-Path $RepoRoot 'templates/.t3/PROJECT_READINESS.md'
$reference = Join-Path $RepoRoot 'skills/orchestrator-master/references/project-readiness.md'
if (!(Test-Path -LiteralPath $template) -or !(Test-Path -LiteralPath $reference)) {
    $failures.Add('Missing engineering readiness template or skill reference')
} elseif ((Get-FileHash $template).Hash -ne (Get-FileHash $reference).Hash) {
    $failures.Add('Readiness criteria differ between project and skills-only installs')
}
foreach ($entry in @('skills/orchestrator-master/SKILL.md', 'prompts/BOOTSTRAP_PROMPT.md', 'scripts/install.sh', 'scripts/install.ps1')) {
    if (!(Select-String -LiteralPath (Join-Path $RepoRoot $entry) -SimpleMatch 'PROJECT_READINESS.md' -Quiet)) {
        $failures.Add("Missing readiness integration in $entry")
    }
}

if ($failures.Count -gt 0) {
    Write-Output ""
    Write-Output "VALIDATION FAILED ($($failures.Count) issue(s)):"
    foreach ($err in $failures) {
        Write-Output "  - $err"
    }
    exit 1
}

Write-Output ""
Write-Output "ALL VALIDATION CHECKS PASSED."
exit 0
