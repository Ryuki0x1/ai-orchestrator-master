---
name: orchestrator-master
description: Master Layer-0 coordinator for multi-sector software delivery, quota-aware model routing, disk-backed .t3 handoffs, and PR safety gates.
---

# AI Orchestrator Master

The active lead session owns planning, delegation, integration, verification, and closure. Any model running that session can follow this workflow using the capabilities its harness exposes. A model switch changes the engine behind the lead role. Keep the goal, approved decisions, active tasks, and completion conditions on disk.

## Start or resume (Phase 0 for new projects)

1. Read `.t3/HANDOFF.md` and `.t3/ORCHESTRATOR_CONFIG.md`. Recover the goal, phase, next unfinished task, verified revision, and in-flight work. Check the checkout and reconcile active tasks through the harness before dispatching or retrying. Preserve existing decisions and handoffs across model switches and compaction.
2. For a new project or missing roster, discover live capabilities and ask only about consequential choices: project scope and constraints, preferred accounts and quota use, optional sectors and skills, Git strategy, and [Learner Mode](./references/learner-mode.md) if relevant. Present the exact provider instance, model ID, and effort option for each proposed route and fallback, plus the external skills. Get approval before installing, dispatching on new routes, or writing the new configuration and handoff.
3. Keep the layer cap. Sector skills are lazy playbooks. The lead dispatches isolated builders directly. A scout may draft a worker brief or resolve a hard design question, then returns the result to the lead for dispatch. Keep the independent reviewer read-only and separate from the builder.

## Drive work to completion (Phases 1–3)

1. **Plan (Phase 1).** Define the deliverables, dependencies, and proof of completion. Resolve consequential uncertainties with the user and put durable decisions in the existing handoff or relevant research, design, and architecture specs. Use direct execution for small work. For delegated or multi-stage delivery, a new UI direction, or material review and release work, load the [delivery playbook](./references/delivery-playbook.md). Load only the guidance that resolves a concrete need. Use optional packs and Learner Mode as enabled.
2. **Route and run (Phase 2).** Use the [approved roster and live capabilities](./references/model-routing.md) and the [risk-based Git policy](./references/git-pr-safety.md). Lock shared contracts before parallel lanes start. Give workers a verified base, exclusive file scope, concrete expected behavior, exact checks, and a stop condition.
3. **Integrate and review (Phase 3).** Treat worker completion as input to the next decision. Inspect the diff and evidence, integrate verified work, rerun applicable checks on the integrated revision, and open each newly unblocked task from that verified base. Apply the review gate for the actual risk. Batch fixes and independently recheck material changes.
4. **Continue.** Work on ready items while workers run. When only in-flight work remains, record the resume point and use the harness's completion or wait mechanism. If it resumes the lead on completion, yield to that event. If it cannot resume automatically, report what is pending and what will resume it. A plan, dispatch, worker result, or recoverable failure is an intermediate checkpoint.
5. **Close.** Finish when the requested evidence is verified, the user asked for a checkpoint, or every remaining path needs a user decision, authorization, unavailable capability, or an external result. While one lane is blocked, continue authorized independent work. Record what passed, what remains, and the exact next action in the handoff. Keep the top-level handoff under 150 lines.

When existing tools leave a concrete capability gap or the user asks about add-ons, consult the relevant section of the [optional tools catalog](./references/optional-tools.md). Vet one candidate and ask before using it unless that component, action and scope are already approved. Continue with the project’s existing tools where possible while approval is pending.

For an AI team operating model or recurring work across roles that needs clear ownership, approvals or escalation, offer the [AI Company blueprint](./references/optional-tools.md#ai-company-blueprint) as a planning-only option. Use it with the user's approval.

## Verification floor

- **Gate 0:** Run applicable deterministic checks after the final edit.
- **Gate 1:** Review ordinary changes against the brief and scoped diff.
- **Gate 2:** Load `sector-qa-security` for material trust, money, migration, concurrency, or contract risks, multi-worktree merges, and release PRs. Require an independent read-only verdict. Material findings and missing required evidence block approval.

## Project readiness

At setup or first adoption, open [the readiness checklist](./references/project-readiness.md) and initialize missing `.t3/PROJECT_READINESS.md` from it. Preserve existing evidence. Before building, define delivery scope, risks, required checks per interface and a reproducible failure case. At Gate 0 and before release, update the record against the actual revision. Link it from the handoff. Separate local results from hosted checks. Unknown or failed required checks prevent declaring readiness. Do not add irrelevant infrastructure or grant publication authority through this process.

At project kickoff, screen the [optimization checklist](./references/project-optimization.md) in the PRD or readiness record. Record applicability, compare viable options for material choices, and carry selected criteria into implementation and review. Revisit affected decisions when the system changes. Adoption depends on the project's needs and evidence.

Record applicable security checks and gaps there. When the work calls for defensive security review, use the on-demand workflow under `sector-qa-security` and the existing risk gates.
