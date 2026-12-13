# Abstract Capability Tiers & Quota-Aware Model Routing

Never hardcode one vendor's model across every project. Route tasks through **four abstract capability tiers (`T0`–`T3`)**, bound dynamically in `.t3/ORCHESTRATOR_CONFIG.md` after checking live providers (e.g., `orchestrator_capabilities`).

## 1. Capability Tiers

| Tier | Role & Scope | Complexity Boundary | Typical Effort |
| :--- | :--- | :--- | :--- |
| **`T0` — Orchestrator / Architect** | Phase 0 Q&A, global architecture, spec synthesis, coordination, final verification | Does **not** run long multi-file coding loops | `high` (Phase 1) / `high` (Phase 2+) |
| **`T1` — Fast Scout & Light Builder** | Focused UI/library research, small button/animation spikes, CSS tweaks, boilerplate, routine unit tests, docs | **Never** assigns core backend logic, auth, DB migrations, or multi-file architecture | `low`–`medium` (or `xhigh` for scoped `gpt-6-luna` research) |
| **`T2` — Primary Engineering Workhorse** | All heavy coding: multi-file services, state management, mobile/Linux systems, DB migrations, CI/CD, E2E tests, review fixes | Core implementation engine | `medium`–`high` (`xhigh` for complex logic) |
| **`T3` — Read-Only Senior Reviewer** | Diff review, security audit, race conditions, contract compliance | **Read-only audit ONLY** — never used for feature implementation | `high`–`xhigh` |

---

## 2. Example Provider Presets (Open-Source Portable)

### Preset A: Codex-Heavy + Antigravity Quota Conservation *(Ideal when Codex has larger quota)*
*Use when user wants Antigravity/Claude limits preserved for orchestration and deep planning:*
- **`T0` Phase 1 (Greenfield Architecture):** `antigravity` -> `gemini-4-carbon` (`thought_level: "high"`) or `gemini-pro-orchestrator`
- **`T0` Phase 2+ (Loop Coordinator):** `antigravity` -> `gemini-4-neon` / `gemini-pro-orchestrator-neon`
- **`T1` Fast Scout / Light UI:** `codex` -> `gpt-6-luna` (`reasoningEffort: "xhigh"` for focused UI/library research) or `gpt-6.1-sol` (`"low"`–`"medium"`); fallback `gemini-4-hydrogen`
- **`T2` Primary Engineering Workhorse:** `codex` -> `gpt-6.1-terra` (`reasoningEffort: "medium"` | `"high"` | `"xhigh"`)
- **`T3` Read-Only Senior Reviewer:** `codex` -> `gpt-6.2-sol` (`reasoningEffort: "high"` | `"xhigh"`)
- *Guardrail:* Skip `gpt-6.2-astra` by default unless the user explicitly asks for it.

### Preset B: Antigravity / Claude Balanced
*Use when Claude or Gemini quotas are primary:*
- **`T0` Architect / Coordinator:** `claude-opus-5-5` or `gemini-4-carbon` -> `gemini-4-neon`
- **`T1` Fast Scout / Light UI:** `claude-haiku-5-5` or `gemini-4-hydrogen`
- **`T2` Primary Engineering Workhorse:** `claude-sonnet-5-5` (`effort: "high"`) or `gemini-4-carbon`
- **`T3` Read-Only Senior Reviewer:** `claude-opus-5-5` or `gpt-6.2-sol` (if Codex available)

### Preset C: Single-Provider Fallback (All-Codex / All-Gemini / Cursor / OpenCode)
- **All-Codex:** `T0` `gpt-6.2-sol` / `gpt-6.1-terra` (`high`) -> `T1` `gpt-6-luna` / `gpt-6.1-sol` -> `T2` `gpt-6.1-terra` (`high`/`xhigh`) -> `T3` `gpt-6.2-sol` (`xhigh`).
- **All-Gemini:** `T0` `gemini-4-carbon` / `gemini-4-neon` -> `T1` `gemini-4-hydrogen` -> `T2` `gemini-4-carbon` -> `T3` `gemini-4-carbon` (fresh read-only context).
- **Single-Account / No Subagent Delegation:** Run sequential phases in the root thread while still writing `.t3/specs/` and `.t3/handoffs/` and performing a dedicated read-only self-review pass on `git diff` before completion.

---

## 3. T3 Code `delegate_task` Mapping Rules
1. Call `orchestrator_capabilities` once per thread before the first `delegate_task` to retrieve exact `providerInstanceId` values and valid `options` keys/values (`reasoningEffort` on `codex`, `thought_level` on `antigravity`, `effort` on `claudeAgent`).
2. Always pass `isolation: "worktree"` for parallel coding builders or risky experiments so uncommitted root edits never collide.
3. Pass `isolation: "shared"` (default) for read-only scouts (`sector-research`) or read-only reviewers (`sector-qa-security`) auditing the current tree or branch diff.
