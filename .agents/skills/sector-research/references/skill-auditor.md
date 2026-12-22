# Skill Auditor & Anti-Bloat Gate (On-Demand Reference)

Evaluate any candidate skill (from `skills.sh`, GitHub, or a local folder) **before** installing it so the agent never loses reasoning quality to context bloat or conflicting instructions.

## Step 0: Zero-Token Deterministic Pre-Check (Run First)
Before spending LLM tokens reading a skill's prose, run automated static checks:
- Local repo validator: `scripts/validate-skills.ps1` (frontmatter schema, L1/L2 token budgets, description length `<= 1,024` UTF-16 chars for Codex/Copilot, Unicode hygiene, secret/privacy lint).
- Optional CI/dev static gate: `NVIDIA/SkillEvaluator` CLI (`skillevaluator validate --tiers 1 --no-llm` and `skillevaluator harness-check`) — 0 LLM tokens for static security, Gitleaks/Bandit, prompt-injection, and cross-harness loader checks. *(Do **not** install `NVIDIA/SkillEvaluator` as an always-on agent skill.)*

## 5-Metric Evaluation Rubric

1. **Token Weight (L1 / L2 / L3 Check):**
   - Measure YAML frontmatter (`name` + `description`): target **<200 bytes** (~50 tokens) always-on. Flag >400 bytes or >1,024 UTF-16 chars in `description`.
   - Measure `SKILL.md` body: target **<10 KB** (~2,500 tokens). Flag >20 KB unless heavy data is isolated in `references/` or `scripts/`.
   - Inspect `references/` and `scripts/`: confirm heavy assets are lazy-loaded (Level 3), not stuffed into `SKILL.md`.
2. **Signal-to-Noise Ratio:**
   - Does it enforce concrete workflows, deterministic scripts, checkable invariants, or curated domain data?
   - Or is it vague motivational prose the base model already knows?
3. **Overlap & Conflict Check:**
   - Compare against already-installed skills (especially in Design, Workflow/Planning, and Code Review/Audit).
   - Never install two opinionated workflow orchestrators (e.g., `superpowers` + `orchestrator-master`), multiple competing UI taste packs, or overlapping audit skills at once.
4. **Real-World Proof & Maintenance:**
   - Check maintenance and evidence of task-level improvement. Use adoption and issue activity as context.
5. **Security & Supply-Chain Sanity:**
   - Inspect `scripts/*` and shell instructions before running anything. Flag unpinned `curl | sh`, opaque binaries, hidden Unicode/bidi characters, or prompt-injection risks in untrusted skills.

## Behavior and activation checks

For a material workflow change, a description change, or promotion to core, choose a few realistic prompts and write observable acceptance checks before running them. Compare the published and candidate versions using the same base, model, effort, tool access and harness in fresh sessions. For a new skill, use the same setup without it as the baseline.

- **Activation:** Include intended tasks and near misses. Use normal discovery without naming or preloading the tested skill. Record the observed load or mark activation unknown if the harness exposes no trace.
- **Behavior:** Load each version explicitly to isolate the workflow. Check scope, approved routing, command results, handoff continuity and the evidence required for the verdict. Record actual tool actions and artifacts separately from plans or self-reports.
- Repeat cases before drawing reliability conclusions. Record configuration, per-run outcomes and regressions. Keep costs and timing as observations when available. Treat simulations as instruction checks and label any missing live evidence. Reject newly introduced failures of required invariants.

Start with a tiny direct edit, a resumed task with a quota-blocked route, and a synthetic permission review. Add cases for failures observed in real work. Run static validation separately.

## Verdict Categories
Assign every audited skill **one** clear verdict:
- **`CORE`** — High ROI, lean, zero overlap; install by default.
- **`CONDITIONAL`** — Strong for specific stacks/tasks (e.g., mobile, React, codebase graph, security audit); install only when the project needs it.
- **`EXTENSION_PACK`** — Specialized domain (3D/Sculta, Video/Diagrams, AppSec/RE); keep in `packs/` at 0 tokens until activated.
- **`CONCEPT_ONLY`** — Great philosophy or CLI tool, but installing the skill bundle causes bloat/conflict; extract core rules into `AGENTS.md` or run as a CLI/CI check only.
- **`DROP`** — Redundant, bloated, stale, or lower quality than an existing pick.

Write audit entries using: `[Skill | Source | Size/Load | Overlap | Verdict | Rationale]`.
