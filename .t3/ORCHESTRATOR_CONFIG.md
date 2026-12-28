# Orchestrator Configuration (`.t3/ORCHESTRATOR_CONFIG.md`)

## 1. Active Project & Governance Profile
- **Project Name:** AI Orchestrator Master
- **Target Platform(s):** T3 Code / Codex / Claude Code / Antigravity (Portable Agent Skills + `.t3/` Project OS)
- **Quota Priority Policy:** Codex-heavy execution & reviews (`codex`), conserving Antigravity (`antigravity`) limits for Layer 0 orchestration
- **Learner Mode:** `off`
- **Git / PR Safety Gate:** `smart-risk-based`

## 2. Enabled Sectors & Extension Packs
- **Core Sectors (Active):** `orchestrator-master`, `sector-research` *(includes on-demand `references/skill-auditor.md`)*, `sector-design`, `sector-engineering`, `sector-qa-security`
- **Extension Packs (Zero-Overhead Opt-In):** `3d-spatial` (`packs/3d-spatial`), `media-diagrams` (`packs/media-diagrams`), `appsec-re` (defensive application security, `packs/appsec-re`)

## 3. Default Capability Tier Routing
| Tier | Role | Preferred Provider | Preferred Model & Effort |
| :--- | :--- | :--- | :--- |
| **`T0` (Phase 1)** | Architect & Spec Lock | `antigravity` | `gemini-4-carbon` (`thought_level: "high"`) |
| **`T0` (Phase 2+)** | Loop Coordinator | `antigravity` | `gemini-4-neon` / `gemini-pro-orchestrator-neon` |
| **`T1`** | Fast Scout & Light UI | `codex` | `gpt-6-luna` (`"xhigh"` scout) / `gpt-6.1-sol` (`"low"`–`"medium"`) |
| **`T2`** | Primary Engineering Workhorse | `codex` | `gpt-6.1-terra` (`"medium"`–`"high"`, `"xhigh"` complex) |
| **`T3`** | Read-Only Senior Auditor | `codex` | `gpt-6.2-sol` (`"high"`–`"xhigh"`) |
