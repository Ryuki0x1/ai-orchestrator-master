<a id="top"></a>

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="./assets/banner-dark.svg" />
    <img src="./assets/banner-light.svg" alt="AI Orchestrator Master — Multi-sector AI Engineering Corporation" width="100%" />
  </picture>
</p>

<p align="center">
  <strong>A lean, quota-aware, multi-sector AI Engineering Corporation &amp; zero-amnesia <code>.t3</code> Project OS for T3 Code, OpenAI Codex, Claude Code, and Antigravity.</strong>
</p>

<p align="center">
  <a href="https://github.com/Ryuki0x1/ai-orchestrator-master/actions/workflows/validate.yml"><img src="https://github.com/Ryuki0x1/ai-orchestrator-master/actions/workflows/validate.yml/badge.svg" alt="Validate CI" /></a>
  <a href="https://github.com/Ryuki0x1/ai-orchestrator-master/releases/tag/v1.8.0"><img src="https://img.shields.io/github/v/release/Ryuki0x1/ai-orchestrator-master?style=flat-square&amp;label=Release&amp;color=0EA5E9&amp;labelColor=0D1117" alt="Release" /></a>
  <a href="./LICENSE"><img src="https://img.shields.io/badge/License-MIT-10B981?style=flat-square&amp;labelColor=0D1117" alt="License: MIT" /></a>
  <a href="./skills/orchestrator-master/SKILL.md"><img src="https://img.shields.io/badge/Format-Agent_Skills-38BDF8?style=flat-square&amp;labelColor=0D1117" alt="Format: Agent Skills" /></a>
  <a href="./docs/SKILLS_AUDIT.md"><img src="https://img.shields.io/badge/L1_Overhead-~203_tokens-6366F1?style=flat-square&amp;labelColor=0D1117" alt="L1 Overhead ~203 tokens" /></a>
  <a href="#quick-start"><img src="https://img.shields.io/badge/skills.sh-npx_skills_add-F59E0B?style=flat-square&amp;labelColor=0D1117" alt="skills.sh" /></a>
</p>

<p align="center">
  <a href="#quick-start"><strong>Quick Start</strong></a> &nbsp;&#183;&nbsp;
  <a href="#architecture">Architecture</a> &nbsp;&#183;&nbsp;
  <a href="#sectors--packs">Sectors &amp; Packs</a> &nbsp;&#183;&nbsp;
  <a href="#curated-skills-audit">Skills Audit</a> &nbsp;&#183;&nbsp;
  <a href="#install--verification">Install</a>
</p>

---

<table>
<tr>
  <td width="33%"><strong>01 / QUOTA-AWARE ROUTING</strong><br />Maps abstract <code>T0&#8211;T3</code> capability tiers to your live accounts so fast models scout, workhorses build, and a read-only senior auditor reviews.</td>
  <td width="33%"><strong>02 / ZERO-AMNESIA <code>.t3</code> OS</strong><br />Keeps <code>HANDOFF.md</code> under 150 lines while isolating deep specs and per-task reports on disk—eliminating telephone-game drift.</td>
  <td width="33%"><strong>03 / ANTI-BLOAT CURATION</strong><br />All 5 core skills consume ~203 always-on tokens combined. On-demand rubrics &amp; extension packs (3D, media, AppSec) cost 0 tokens until activated.</td>
</tr>
</table>

<h2 id="quick-start">Quick Start</h2>

### Option A &#8212; One-Shot GitHub Bootstrap Prompt *(Recommended)*

Replace **`[DESCRIBE YOUR PROJECT / GOAL HERE]`** and paste into **T3 Code**, **Codex**, **Claude Code**, or **Antigravity**. The agent detects your active accounts/models, runs a short onboarding Q&amp;A, proposes a tailored **Model &amp; Skill Roster** for your approval, and launches Phase 1:

```text
Install and initialize AI Orchestrator Master from:
https://github.com/Ryuki0x1/ai-orchestrator-master
(or via `npx skills add Ryuki0x1/ai-orchestrator-master`)

My project goal:
[DESCRIBE YOUR PROJECT / GOAL HERE]

Follow this sequence BEFORE writing project code:
1. Fetch https://github.com/Ryuki0x1/ai-orchestrator-master into a temp dir, inspect my live accounts/models (`orchestrator_capabilities` or active CLI config) and existing skills, and read `registry/skills.manifest.json`, `docs/SKILLS_AUDIT.md`, and `skills/orchestrator-master/references/model-routing.md`.
2. Ask me a concise onboarding Q&A:
   - Install scope: Project-Local (`.agents/skills/` + `.t3/`, recommended default) vs. Global (`~/.agents/skills/`).
   - Account & quota priority: show the accounts/models you detected and ask which should run heavy engineering/audits vs. which to conserve.
   - Sectors & packs: recommend only the core skills and optional extension packs (`3d-spatial`, `media-diagrams`, `appsec-re`) that fit my project goal (no bloated/overlapping skills).
   - Learner Mode (Socratic architecture checkpoints) vs. Ship Mode.
   - Git/PR safety: confirm Smart Risk-Based branch/worktree + Draft PR recommendations for v2 pivots and major changes.
3. Present a Proposed Agent & Model Roster table (`T0` Architect/Coordinator, `T1` Fast Scout/Light UI, `T2` Primary Engineering Workhorse, `T3` Read-Only Senior Reviewer) plus exact skills to install, and pause to ask: "Is this roster okay with you?"
4. Once I confirm, install for the approved scope, write `.t3/ORCHESTRATOR_CONFIG.md` and `.t3/HANDOFF.md`, and load `orchestrator-master`. At kickoff, screen `references/project-optimization.md` from the orchestrator skill in the PRD or `.t3/PROJECT_READINESS.md`.
```

*(Standalone prompt template: [`prompts/BOOTSTRAP_PROMPT.md`](./prompts/BOOTSTRAP_PROMPT.md).)*

### Option B &#8212; Universal `skills.sh` CLI

```bash
npx skills add Ryuki0x1/ai-orchestrator-master
```

---

<h2 id="architecture">Architecture: Enterprise Org Without Context Rot</h2>

One lead session owns planning, dispatch, integration, and verification across model switches. Sector guidance loads on demand, and live delegation stays within two layers.

```mermaid
flowchart LR
    subgraph Onboard ["0 · Onboard &amp; Route"]
        direction TB
        P0["Layer 0: Master Orchestrator (T0)"] --> QA["Q&amp;A + Quota Roster Approval"]
    end
    subgraph State ["1 · Spec &amp; Disk OS (.t3/)"]
        direction TB
        CFG["ORCHESTRATOR_CONFIG.md"] --> HND["HANDOFF.md (&lt;150 lines)"] --> SPC["specs/ (Research, Design, Contracts)"]
    end
    subgraph Build ["2 · Isolated Build (Worktrees)"]
        direction TB
        R["sector-research (T1/T2)"]
        D["sector-design (T1/T2)"]
        E["sector-engineering (T2 Builders)"]
    end
    subgraph Gate ["3 · 3-Level Audit Funnel &amp; PR"]
        direction TB
        AUD["Gate 0 (0-tok Scripts) &#8594; Gate 1 (Diff) &#8594; Gate 2 (T3 Read-Only)"] --> PR["Fix Loop &#8594; Smart PR"]
    end
    Onboard --> State --> Build --> Gate
```

### Worker briefs and review

- **Start from the approved roster.** Confirm the provider, model, and effort before dispatch. Give each worker the pinned base, owned files, acceptance examples, and exact checks.
- **Give workers the procedure they can use.** Point to the relevant skill section when it is readable from the worker’s checkout. Include the steps and guardrails in the brief when it is unavailable.
- **Carry the same criteria into review.** Send the pinned diff, changed files, check results, skips, and open risks. Identify which results came from the builder and which were independently verified. Material risks require a read-only independent verdict.

See the [delivery playbook](./skills/orchestrator-master/references/delivery-playbook.md) for the brief and reviewer evidence.

---

<h2 id="sectors--packs">Core Sectors &amp; Opt-In Extension Packs</h2>

### Core Sectors (`~203` always-on L1 tokens across all 5 skills)

| Skill | Layer / Role | What It Owns |
| :--- | :--- | :--- |
| **[`orchestrator-master`](./skills/orchestrator-master/SKILL.md)** | Lead agent | Persistent lead role across model switches, approved routing (`T0&#8211;T3`), and an on-demand [delivery playbook](./skills/orchestrator-master/references/delivery-playbook.md) |
| **[`sector-research`](./skills/sector-research/SKILL.md)** | Intelligence | Live doc/SDK verification, UI kit scouting, `.t3/specs/RESEARCH_BRIEF.md`, on-demand [`skill-auditor`](./skills/sector-research/references/skill-auditor.md) |
| **[`sector-design`](./skills/sector-design/SKILL.md)** | Design &amp; UX | Anti-slop trio (`impeccable` + `DESIGN.md` + `web-design-guidelines`), visual QA |
| **[`sector-engineering`](./skills/sector-engineering/SKILL.md)** | Systems &amp; Code | Web, iOS/Android, Desktop/Linux, APIs, DBs, CI/CD (`ponytail` YAGNI + `tdd`) |
| **[`sector-qa-security`](./skills/sector-qa-security/SKILL.md)** | Risk-Gated Audit | Deterministic checks, scoped diff review, independent review for material risk, and an on-demand [defensive audit](./skills/sector-qa-security/references/defensive-audit.md) |

### Zero-Overhead Extension Packs (`0` tokens until enabled)

When a task has a tooling gap, the lead can consult the [optional tools catalog](./skills/orchestrator-master/references/optional-tools.md), vet a candidate and ask before using it.

For recurring work across multiple roles, opt into the [AI Company blueprint](./skills/orchestrator-master/references/optional-tools.md#ai-company-blueprint) to map owners, handoffs and approval limits before execution.

| Pack | Trigger | Curated Tooling |
| :--- | :--- | :--- |
| **[`packs/3d-spatial`](./packs/3d-spatial/PACK.md)** | 3D / CAD / WebGL | **Sculta** (~1.7 MB Rust/WASM declarative CAD), **Three.js / R3F**, **Blender MCP** |
| **[`packs/media-diagrams`](./packs/media-diagrams/PACK.md)** | Video / Diagrams | **HyperFrames**, **ibelick/skills**, **Lemo Opuscar**, **Remotion**, **webreel**, **Archify**, **Diagram Design** |
| **[`packs/appsec-re`](./packs/appsec-re/PACK.md)** | Defensive AppSec | Choose relevant source, dependency, secret, or image checks from the [tooling review](./docs/DEFENSIVE_SECURITY_TOOLS.md) |

---

<h2 id="curated-skills-audit">Curated Skills Audit</h2>

Instead of bundling 300+ redundant skills and burning thousands of context tokens every turn, **[`docs/SKILLS_AUDIT.md`](./docs/SKILLS_AUDIT.md)** and **[`registry/skills.manifest.json`](./registry/skills.manifest.json)** evaluate **23 trending skills &amp; frameworks** (including `NVIDIA/SkillEvaluator`), the **5-skill Design Tier List**, and top **`skills.sh` picks**—keeping only **4** core external recommendations (`find-skills`, `grill-me`, `ponytail`, `impeccable`), moving specialized/audit skills to **Conditional** slots, and explicitly marking **`do_not_stack`** exclusions (`ECC`, `superpowers`, `NVIDIA/SkillEvaluator` skill bundle, `unslop`, `baseline-ui`).

---

<h2 id="install--verification">Install &amp; Verification</h2>

To resume an existing project, tell the active model to run as the lead using `orchestrator-master`, read the project handoff and approved roster, and continue to verified completion or a concrete blocker.

For an existing install, update the published skill folders in their current discovery paths, including the orchestrator's `references/` directory. Keep the project's own `.t3/` and `AGENTS.md`; the installer force option can replace customized governance, or spec templates. The richer task handoff fields are optional for existing projects.

<details>
<summary><strong>Manual Install Scripts &amp; Supported Harnesses (Windows PowerShell &amp; macOS/Linux)</strong></summary>

| Harness | Discovery Path | Supported Install |
| :--- | :--- | :--- |
| **T3 Code / Antigravity / Codex** | `.agents/skills/` or `skills/` | `npx skills add Ryuki0x1/ai-orchestrator-master` or `install.ps1` / `install.sh` |
| **Claude Code / Cursor / OpenCode** | `.agents/skills/` or `.claude/skills/` + `AGENTS.md` | `install.ps1 -LinkClaude` / `install.sh --link-claude` or `npx skills add` |

**Windows (PowerShell):**
```powershell
# Project-local install (recommended; add -LinkClaude for .claude/skills/)
.\scripts\install.ps1 -TargetDir "C:\path\to\your-project"

# Or install core skills globally (supports -LinkCodex, -LinkGemini, -LinkClaude)
.\scripts\install.ps1 -Global
```

**macOS / Linux (Bash):**
```bash
# Project-local install (recommended; add --link-claude for .claude/skills/)
./scripts/install.sh --target /path/to/your-project

# Or install core skills globally (supports --link-codex, --link-gemini, --link-claude)
./scripts/install.sh --global
```

</details>

<details>
<summary><strong>Repository Layout &amp; Dual-Path Skill Mirror</strong></summary>

```text
ai-orchestrator-master/
├── AGENTS.md                       # Root governance & 2-layer delegation cap
├── assets/                         # Adaptive dark/light studio SVGs
├── docs/SKILLS_AUDIT.md            # Public 22-skill + skills.sh audit
├── packs/                          # Zero-overhead opt-in packs (3d, media, appsec)
├── prompts/BOOTSTRAP_PROMPT.md     # Standalone copy-paste onboarding prompt
├── registry/skills.manifest.json   # Curated manifest & do_not_stack rules
├── scripts/                        # install.ps1, install.sh, validate-skills.ps1
├── skills/                         # Canonical skills.sh discovery mirror
├── .agents/skills/                 # Workspace-native T3/Codex/Antigravity mirror
└── templates/.t3/                  # Zero-amnesia .t3/ Project OS templates
```

</details>

<details>
<summary><strong>Local Validation &amp; CI Checks</strong></summary>

Run the token-budget, SVG XML, dual-path parity, manifest, template, and privacy validator:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\validate-skills.ps1
```

Automated validation runs on every push and pull request via [`.github/workflows/validate.yml`](./.github/workflows/validate.yml).

Use the [orchestration smoke cases](./evals/orchestration-smoke.md) to compare behavior on a direct edit, quota recovery, and a tenant-permissions review. The initial v1.4.0 comparison used read-only simulations. Live skill activation is a separate check.

</details>

### Engineering readiness

Start with `.t3/PROJECT_READINESS.md` at kickoff. Define the user outcome, negative control, delivery target, and checks for every shipped interface. Record evidence and gaps at each milestone and before release. Both project installers ship the template and preserve existing readiness and review records during upgrades.

Screen the [project optimization checklist](./skills/orchestrator-master/references/project-optimization.md) in your PRD or readiness record. It covers performance, UX, security, scaling, reliability, and AI features. Compare material choices with the current or simplest viable option, record the selected checks and evidence, and revisit them as the system changes.

---

<p align="center">
  <a href="https://github.com/Ryuki0x1">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="./assets/footer-dark.svg" />
      <img src="./assets/footer-light.svg" alt="AI Orchestrator Master — Made with love by @Ryuki0x1" width="100%" />
    </picture>
  </a>
</p>

<p align="center"><a href="#top">Back to top &#8593;</a></p>
