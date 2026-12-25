# One-Shot GitHub Bootstrap Prompt

Copy the prompt below, replace **`[DESCRIBE YOUR PROJECT / GOAL HERE]`** with what you want to build, and paste it directly into **T3 Code**, **Codex**, **Claude Code**, or **Antigravity**.

```text
Install and initialize **AI Orchestrator Master** from:
https://github.com/Ryuki0x1/ai-orchestrator-master
(or via `npx skills add Ryuki0x1/ai-orchestrator-master`)

My project goal:
[DESCRIBE YOUR PROJECT / GOAL HERE]

Follow this exact onboarding and optimization sequence BEFORE writing project code:

1. **Fetch & Check Environment (Read-Only First):**
   - Clone or fetch `https://github.com/Ryuki0x1/ai-orchestrator-master` into a temporary directory (or fetch via `npx skills add Ryuki0x1/ai-orchestrator-master` after step 3; do not pollute my repo root yet).
   - Inspect my active AI providers, accounts, models, and effort levels (call `orchestrator_capabilities` in T3 Code, or inspect active CLI providers/configs) and scan any existing `.agents/skills`, `~/.codex/skills`, `~/.claude/skills`, or `.t3/` files.
   - Read `registry/skills.manifest.json`, `docs/SKILLS_AUDIT.md`, and `skills/orchestrator-master/references/model-routing.md` from the downloaded pack.

2. **Interactive Onboarding Q&A (Ask Concisely Before Installing or Routing):**
   Ask me a short, structured set of questions covering:
   - **Install Scope:** Install into this repo only (Project-Local `.agents/skills/` + `.t3/` — recommended default) OR install core skills globally (`~/.agents/skills/`) too?
   - **Account & Quota Priority:** List the active accounts/providers you detected on my machine and ask which account(s) should take heavy coding/review loads vs. which ones to conserve (e.g., Codex-heavy vs. Antigravity/Claude conservation).
   - **Sectors & Optional Extension Packs:** Based on `[MY PROJECT GOAL]`, recommend which sectors & packs to enable (`3d-spatial` for Sculta/Blender/Three.js, `media-diagrams` for video/diagrams, `appsec-re` for pentest/RE/BLA) and which conditional skills from `registry/skills.manifest.json` (`impeccable`, `awesome-design-md`, `design-mobile-apps`, `react-best-practices`, `graphify`, etc.) actually fit—avoiding bloated or overlapping skills.
   - **Experience Mode:** Enable **Learner Mode** (Socratic checkpoints explaining *why* architectural choices are made) or stay in fast **Ship Mode**?
   - **Git & PR Safety Gate:** Confirm Smart Risk-Based Git safety (automatically recommending branches/worktrees + Draft PRs when creating new versions, major refactors, or experiments on existing repos).

3. **Propose & Confirm the Custom Roster (Mandatory Gate):**
   After I answer, output a clear **Proposed Agent & Model Roster** table mapping:
   - `T0` Architect (Phase 1) & Loop Coordinator (Phase 2+)
   - `T1` Fast Scout / Light UI Builder
   - `T2` Primary Engineering Workhorse
   - `T3` Read-Only Senior Reviewer (never edits production code)
   alongside the exact lean list of skills to install.
   Ask explicitly: **"Is this roster and skill plan okay with you, or would you like to swap any model/account?"**
   Wait for my "yes" before modifying anything.

4. **Install, Lock State & Launch Phase 1:**
   Once I approve:
   - Run the installer (`scripts/install.ps1` on Windows or `scripts/install.sh` on macOS/Linux) for the approved scope, plus only the approved project-relevant external skills.
   - Write our locked decisions into `.t3/ORCHESTRATOR_CONFIG.md` and initialize `.t3/HANDOFF.md`.
   - Initialize or resume `.t3/PROJECT_READINESS.md` with the delivery target, user outcome, negative control and required checks. Preserve existing decisions.
   - Screen the orchestrator skill's `references/project-optimization.md` catalog in the PRD or readiness record. Select relevant checks, compare material options with a baseline, and record how the chosen system will be verified.
   - Activate `.agents/skills/orchestrator-master/SKILL.md` and start **Phase 1 (Research & Architecture Spec)** for my project goal.
```
