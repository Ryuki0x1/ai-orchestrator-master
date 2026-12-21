# Capability Tiers and Project Roster

Tiers describe assignments. Bind them to the project's approved provider, model, and options in `.t3/ORCHESTRATOR_CONFIG.md`. The current session retains the T0 lead role after a model or provider switch. The project's approved worker routes still govern dispatch.

| Tier | Assignment |
| --- | --- |
| **T0 — Lead** | Plan, clarify, divide work, coordinate, integrate, verify, and maintain the handoff. Do bounded direct work where appropriate. |
| **T1 — Scout or light builder** | Focused research, design/spec drafting, or well-bounded edits. Use a reasoning-capable approved route when a spec needs deeper analysis. |
| **T2 — Engineering builder** | Implementation, tests, CI, migrations, and corrections. Prefer the approved cost-effective route when it can meet the contract. Tighten inputs and examples before increasing effort. |
| **T3 — Independent reviewer** | Read-only review for Gate 2. Use the approved effort appropriate to severity and uncertainty. |

## Dispatch and recovery

1. Confirm the approved provider instance, live model ID, exact effort option, and required isolation or permissions in the harness that will run the task. If a legacy roster entry can match multiple live routes or effort values, ask the user to approve the exact choice before dispatch. A cached label or similar model name is insufficient when routes differ. In T3 Code, call `orchestrator_capabilities` once before the first `delegate_task`, and recheck after an error or a user-requested provider change. Use the actual option keys and values from that catalog.
2. Dispatch only through an approved route, including the requested effort. Check the returned dispatch metadata when available. If it differs materially, stop that attempt, preserve any partial work, and resolve the mismatch before retrying. Avoid duplicate active attempts.
3. Classify failures using observed evidence:
   - **Quota:** Record the limit or reset information if available. Wait for the confirmed route to recover or use an already approved fallback for the same tier.
   - **Startup, configuration, or capability:** Verify the actual runner, catalog, and permissions. Fix the recoverable prerequisite and retry on the approved route. Keep work ready while resolving the error.
   - **Output quality:** Identify the unmet example, test, or review finding. Tighten the brief, batch related fixes, and use an approved effort or route if escalation is justified.
4. Stop the affected lane if no approved route works and continue independent work. Request approval for any new route. Keep approved fallbacks optional so existing roster tables remain usable. Keep account mappings and operational details project-local.

For example, if a running builder used the harness default and the user sets a higher effort floor, cancel the old attempt through the harness. Record the approved floor and reconcile any partial diff before redispatching with the explicit option. Keep other work within its approved scope.

Use isolated worktrees for parallel builders and risky experiments. Read-only scouts or reviewers may use a shared checkout when allowed and when the evidence identifies an immutable revision. With no delegation tooling, the lead can execute authorized work sequentially and record Gate 0 and Gate 1. Gate 2 still needs an independent reviewer. Record it as pending until one is available.
