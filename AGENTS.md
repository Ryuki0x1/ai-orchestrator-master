# AI Orchestrator Master — Agent Governance (`AGENTS.md`)

This repository operates as a **multi-sector AI Engineering Corporation** designed for T3 Code, Codex, Claude Code, and Antigravity. Every agent operating in this workspace MUST follow these non-negotiable invariants.

## 1. Zero-Amnesia Protocol (Read State First)
- Before planning, coding, or reviewing, read `.t3/HANDOFF.md` and `.t3/ORCHESTRATOR_CONFIG.md` (if present).
- Never rely on chat memory across model switches, context compactions, or new subagent sessions.
- Keep `.t3/HANDOFF.md` compact (`<150` lines). Store detailed specs in `.t3/specs/` and task reports in `.t3/handoffs/`.

## 2. Two-Layer Delegation Cap (No Telephone Game)
- **Layer 0 (CEO / Master Orchestrator):** Runs onboarding Q&A, model/quota routing, global planning, and verification.
- **Layer 1 (Sector Playbooks):** Loaded lazily via `.agents/skills/sector-*/SKILL.md`—never run permanent middle-manager chat loops.
- **Layer 2 (Specialist Workers):** Ephemeral subagents in isolated Git worktrees reading only `.t3/HANDOFF.md` + their assigned `.t3/specs/*.md`.
- **Hard Cap:** Never nest live agent spawning beyond 2 layers (max 2.5 when a short-lived Sector Lead writes a disk spec and exits).

## 3. Model & Effort Routing Policy
- Route every subtask via the Abstract Capability Tiers (`T0`–`T3`) defined in `.t3/ORCHESTRATOR_CONFIG.md`.
- The lead role persists across model switches. Resume from the handoff and use approved worker routes verified against live capabilities.
- **Never** assign multi-file core logic, DB migrations, auth, or CI/CD infrastructure to `T1` light/cheap models—use `T2` workhorses.
- **Never** let a `T3` read-only auditor edit production code; send findings back to a `T2` builder.

## 4. Smart Risk-Based Git, Worktree & PR Safety Gate
- **Recommend a branch/worktree + Draft PR** whenever starting a v2 pivot, major refactor, risky experiment, or parallel build on an existing codebase.
- If no GitHub remote is configured, fall back cleanly to a local feature branch (`feat/...`, `v2/...`, `exp/...`) and inspect the diff before merging.
- Greenfield v0 scaffolding and tiny single-file fixes may commit directly on the working branch when appropriate.

## 5. Engineering & Anti-Bloat Standards
- **YAGNI & Deep Modules:** Write minimal, high-signal, modular code. Prefer standard libraries and existing repo helpers over gratuitous abstractions.
- **Strict Quality:** Strict typing, input validation, structured error handling, zero hardcoded secrets, zero `TODO` / placeholder stubs.
- **Progressive Disclosure:** Do not load irrelevant skills or pack manifests. Respect skill token budgets.

## 6. Ground-Truth Verification Gate (3-Level Audit Cost Funnel)
- **Gate 0 (`0` LLM tokens — Always):** Never claim a file exists, a command works, or tests pass without executing real deterministic verification (tests, linters, type-checks, or syntax validation) after the final edit.
- **Gate 1 (Scoped Diff Check):** Standard multi-file features without high-risk surfaces receive a concise diff check against acceptance criteria.
- **Gate 2 (Independent `T3` Audit):** Material trust, money, migration, concurrency, or contract risks, multi-worktree merges, and release PRs require independent read-only review (`sector-qa-security`). Batch fixes and recheck affected scope. Open material findings or missing required evidence block approval.

## Engineering readiness

Start with `.t3/PROJECT_READINESS.md` at kickoff. Define the user outcome, negative control, delivery target and checks for every shipped interface. Record evidence and gaps at each milestone and before release. Preserve prior decisions on resume. The template ships with the project installers.

Screen the orchestrator's project optimization checklist in the PRD or readiness record. Select options according to the system's needs, compare material tradeoffs and record verification evidence. Revisit the affected decisions as the system changes.
