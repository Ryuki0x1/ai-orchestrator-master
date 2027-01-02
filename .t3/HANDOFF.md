# Project Handoff & Executive State Ledger (`.t3/HANDOFF.md`)

## 1. North Star Goal
- **Objective:** Maintain and evolve **AI Orchestrator Master (`v1.8.0`)** at `https://github.com/Ryuki0x1/ai-orchestrator-master` — a lean, anti-bloat multi-sector AI Engineering Corporation skill pack, `.t3/` Project OS, curated `skills.sh` audit, adaptive studio branding, and one-shot GitHub bootstrapper.
- **Current Phase:** Optional tools and AI Company blueprint
- **Active Branch / PR:** `feat/optional-tools-v1-8`, based on `v1.7.0` at `49ab5b5`
- **Next Unfinished Task:** Validate the opt-in behavior on the next relevant workflow and record observed tool use.

## 2. Spec & Artifact Index
- **Agent Governance:** `AGENTS.md`
- **Orchestrator Config:** `.t3/ORCHESTRATOR_CONFIG.md`
- **Canonical & Workspace Skills:** `skills/` & `.agents/skills/` (5 core skills, `~203` L1 tokens, byte-for-byte parity)
- **On-Demand Skill Auditor:** `skills/sector-research/references/skill-auditor.md` (`0` L1 tokens)
- **On-Demand Delivery Playbook:** `skills/orchestrator-master/references/delivery-playbook.md`
- **On-Demand Architecture Reference:** `skills/orchestrator-master/references/spec-driven-architecture.md`, from the shared Ghost AI case study
- **On-Demand Optimization Checklist:** `skills/orchestrator-master/references/project-optimization.md`, screened in the PRD or readiness record
- **Optional Tools Catalog:** `skills/orchestrator-master/references/optional-tools.md`, used for a specific capability gap with user approval before adoption
- **On-Demand Defensive Audit:** `skills/sector-qa-security/references/defensive-audit.md`, with adoption evidence in `docs/DEFENSIVE_SECURITY_TOOLS.md`
- **Studio Assets:** `assets/banner-dark.svg`, `assets/banner-light.svg`, `assets/footer-dark.svg`, `assets/footer-light.svg`
- **Curated Skill Registry:** `registry/skills.manifest.json` (`v1.8.0`: 5 core / 4 recommended)
- **Public Skills Audit:** `docs/SKILLS_AUDIT.md` (23 evaluated skills including `NVIDIA/SkillEvaluator`)
- **One-Shot Bootstrap Prompt:** `prompts/BOOTSTRAP_PROMPT.md`
- **Extension Packs:** `packs/3d-spatial/PACK.md`, `packs/media-diagrams/PACK.md`, `packs/appsec-re/PACK.md`
- **Template OS:** `templates/.t3/`

## 3. Locked Decisions & Guardrails
- **v1.1.0 Scope:** 5 Core Skills (`~203` L1 tokens) with `skill-auditor` demoted to L3 on-demand, 3-Level Audit Cost Funnel (Gate 0 deterministic `0`-tok scripts -> Gate 1 diff -> Gate 2 high-risk `T3` subagent), slimmed 4-item `core_recommended` manifest, cross-harness loader & Unicode checks in `validate-skills.ps1`, and `.claude/skills` (`-LinkClaude` / `--link-claude`) installer support.
- **Verification Gate:** `scripts/validate-skills.ps1` (YAML frontmatter, L1/L2 token budgets, 1,024-char Codex/Copilot description limit, Unicode hygiene, SVG XML, dual-path parity, manifest JSON, required artifacts, privacy lint) + PowerShell 5.1 AST syntax parse + installer smoke test.

## 4. Task Board
| ID | Deliverable | Status | Notes |
| :--- | :--- | :--- | :--- |
| `T-01`..`T-05` | `v1.0.0` Core Architecture, Studio Assets & GitHub Release | `DONE` | Published `b2b2c92` (`v1.0.0`) |
| `T-06` | Demote `skill-auditor` to L3 (`sector-research/references/`) | `DONE` | Cut L1 overhead `979 B` -> `812 B` (`~203` tok) |
| `T-07` | 3-Level Audit Cost Funnel (`Gate 0 / 1 / 2`) | `DONE` | Updated `AGENTS.md`, `orchestrator-master`, `sector-qa-security` |
| `T-08` | Slim `core_recommended` (10 -> 4) + `NVIDIA/SkillEvaluator` Audit | `DONE` | Updated `skills.manifest.json` & `docs/SKILLS_AUDIT.md` |
| `T-09` | Zero-Token Cross-Harness Checks & Claude `.claude/skills` Support | `DONE` | Upgraded `validate-skills.ps1`, `install.ps1`, `install.sh` |
| `T-10` | Full Validation, Commit, Tag & GitHub Release `v1.1.0` | `DONE` | Published to `Ryuki0x1/ai-orchestrator-master` |
| `T-11` | Portable lead-agent workflow, worker briefs, and delivery evidence | `DONE` | Published in v1.2.0. Five core skills and existing configuration and handoff formats |
- Shared engineering readiness template and skill reference integrated. Both installers preserve the project record under force. Fresh and forced tests passed with PowerShell and Git Bash.
