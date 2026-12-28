# Orchestrator Configuration (`.t3/ORCHESTRATOR_CONFIG.md`)

> Generated during Phase 0 Discovery & Roster Approval Gate. Every session reads this before spawning workers.

## 1. Active Project & Governance Profile
- **Project Name:** `[Project Name]`
- **Target Platform(s):** `[Web | iOS | Android | Desktop | Linux | CLI | API]`
- **Quota Priority Policy:** `[e.g., Codex-heavy + conserve Antigravity / Claude limits]`
- **Learner Mode:** `off` *(toggle `on` for Socratic checkpoints; say "enable learner mode" anytime)*
- **Git / PR Safety Gate:** `smart-risk-based` *(branch/worktree + Draft PR recommended for v2 pivots, major refactors & parallel builds)*

## 2. Enabled Sectors & Extension Packs
- **Core Sectors (Active):**
  - `orchestrator-master` (Layer 0)
  - `sector-research`
  - `sector-design`
  - `sector-engineering`
  - `sector-qa-security`
- **Optional Extension Packs (0 Tokens Unless Enabled):**
  - `3d-spatial`: `disabled` *(Sculta / Three.js / Blender MCP)*
  - `media-diagrams`: `disabled` *(HyperFrames / ibelick / Lemo Opuscar / Archify)*
  - `appsec-re`: `disabled` *(defensive application security checks)*

## 3. Approved Model & Effort Roster

| Tier | Role | Provider (`providerInstanceId`) | Model ID | Effort / Options | Guardrail |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **`T0` (Phase 1)** | Architect & Spec Lock | `[e.g., antigravity]` | `[e.g., gemini-4-carbon]` | `thought_level: "high"` | Switch to fast coordinator after `.t3/HANDOFF.md` locks |
| **`T0` (Phase 2+)** | Loop Coordinator | `[e.g., antigravity]` | `[e.g., gemini-4-neon]` | `thought_level: "high"` | No long coding loops in root thread |
| **`T1`** | Fast Scout & Light UI | `[e.g., codex]` | `[e.g., gpt-6-luna / gpt-6.1-sol]` | `reasoningEffort: "xhigh"` (research) / `"low"`–`"medium"` | Never assign core logic, auth, or migrations |
| **`T2`** | Primary Engineering Workhorse | `[e.g., codex]` | `[e.g., gpt-6.1-terra]` | `reasoningEffort: "medium"`–`"high"` (`"xhigh"` complex) | All heavy multi-file coding & review fixes |
| **`T3`** | Read-Only Senior Auditor | `[e.g., codex]` | `[e.g., gpt-6.2-sol]` | `reasoningEffort: "high"`–`"xhigh"` | **Audit ONLY** — never writes production code |

*(Avoid `gpt-6.2-astra` by default unless explicitly requested.)*

## 4. Installed External Skills (Project Scope)
- `[List only the verified external skills installed for this project]`
