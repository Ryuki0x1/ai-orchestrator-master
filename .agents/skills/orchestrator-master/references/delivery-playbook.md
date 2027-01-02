# Delivery Playbook

Use for delegated work, multi-stage delivery, a new UI direction, or material review and release. The lead owns the queue and decides when the evidence supports moving forward.

## Turn a plan into runnable work

Keep root guidance for repo-wide invariants, permissions, and conventions a worker cannot readily discover. Point to existing build and test configuration. Put subsystem rules with the files they govern when the harness supports scoped instructions.

Keep ready, active, blocked, and verified tasks in the existing handoff or linked specs. Record dependencies, sanitized task IDs, and the next actionable step. Keep raw task handles and account mappings in ignored project-local state and verify that Git excludes it. On resume, compare the actual branch, base/head, diff, and live task state with the handoff. Reuse verified decisions and completed work. If a result arrives twice, reconcile it by task and revision before acting.

Use this brief when dispatching:

```text
Task / outcome:
Role and approved route (tier, model and effort; keep account mapping local):
Exact base commit and checkout:
Owned files and explicit exclusions:
Required skill or inline procedure (steps, guardrails, and required evidence):
Dependencies and relevant contract (types, invariants, or source symbols):
Acceptance examples (input/action -> expected result; include boundary/failure):
Applicable optimization decisions (record link, chosen option, target, failure behavior):
Exact verification commands and what each proves:
Stop condition (missing contract, scope conflict, unavailable prerequisite):
Return (base/head, changed paths, checks/results/skips, remaining risk):
```

The lead can draft the brief or ask a reasoning/design scout to return a narrow spec. The lead validates it against the repo and dispatches the builder. State the outcome, boundaries and evidence, and leave routine implementation choices to a capable worker. When using a lower-cost implementation route, make the branch behavior, interfaces, and fixtures explicit. Assign a capable engineering route for core logic, auth, migrations, or CI.

Match the procedure to the approved role. A scout returns sources and uncertainties. A builder follows the relevant sector skill and returns a patch and verification evidence. An independent reviewer follows the QA skill and returns a verdict and findings. Name the exact skill file or section if it is readable from the worker checkout. Otherwise include the needed steps, constraints and output format in the prompt. Confirm access before dispatch. Never assume the worker inherited the lead's context or can load a skill by name alone.

Verify that the worker can read the handoff, brief, and contract. Share only the relevant context privately if ignored or uncommitted state is missing from its checkout. Give each task a unique report at `.t3/handoffs/<task-id>.md`. Run parallel builders only with disjoint owned files and stable interfaces. Include lockfiles, shared configs, migrations, and shared styles in the ownership check. Give shared changes one owner and sequence dependents behind the verified integration commit. A single lead integrates finished work and reruns the affected checks on the combined tree.

Use existing contract and CI tools. For a new pipeline, establish a reproducible package/build and check baseline before dependent features. Record local runs of CI commands separately from hosted check results.

For a new product or a feature that crosses system boundaries, use the [spec-driven architecture reference](./spec-driven-architecture.md) to record system invariants, link the governing product, design or security decisions, assign ownership, and order dependencies. Before implementation, identify one runnable journey on the intended browser, device, or service and record the fixtures, expected result, and applicable failure or recovery behavior. Verify that journey on the first working slice. If the intended runtime is unavailable, record the gap and what the available substitute can establish.

## Align UI direction before expanding

Agree on the target viewport, reference direction, and any requested library. Show one rendered slice of the actual interaction with an identified fixture or backend. Confirm direction before expanding to more surfaces. Exercise the scoped keyboard, focus, loading/empty/error, and reduced-motion behavior where applicable. Use existing primitives when they meet the brief.

Before copying or adopting a component, verify its upstream source and revision, dependency footprint, applicable terms, and required attribution. Check the required notices in the actual deliverable, such as the built bundle, image, or installer.

## Review, correct, and resume

Run deterministic checks first. Use a lightweight diff check for ordinary changes. For Gate 2, send the independent reviewer the immutable base/head or complete scoped patch, brief, check results, and open risks. Findings should include severity, location, user impact, and the smallest correction. The lead sends one batch of related fixes to the builder and reruns the affected checks. Recheck the changed scope, prior objections, and invariants the fixes could affect. Carry forward settled evidence when its inputs and relevant code still match. A budget limit can pause or narrow delivery. It cannot clear a material finding.

Give the reviewer the same acceptance contract as the builder. Ask the builder to map each criterion to changed files and exact check results. Include skipped checks, known limitations, and any prior finding IDs; keep builder-reported evidence distinct from checks run by the lead or reviewer. Require an independent read-only verdict for the pinned revision.

For a material optimization decision, include the baseline, target, workload, alternatives and like-for-like results in the review packet. Repeat variable measurements and record the applicable behavior regression checks. On the first working slice and when interfaces, dependencies or delivery conditions change, check the affected rows in the [optimization checklist](./project-optimization.md) and add project-specific gaps to the existing PRD or readiness record.

When a material failure recurs, reproduce it and add the smallest deterministic regression check that catches it. Use a fast, scoped hook only if the harness supports it and feedback is needed during editing. If the failure is in agent behavior, add a task case to the skill eval. Keep a brief scoped warning only where a check cannot express the rule, and prune warnings once a check covers them.

When an integration failure spans components or resists the first focused fix, use the [triage procedure](./spec-driven-architecture.md#triage-one-integration-failure) to isolate the failing boundary and record sanitized evidence.

When a worker finishes, inspect its actual revision, scope, and evidence before integrating or releasing dependents. When a route fails, follow the [routing reference](./model-routing.md), preserve any partial work, and continue unrelated ready items. If the harness sends completion events, use the event to resume from the handoff. If it offers a documented wait, use that when no work is ready. Resume an existing task where supported and keep one active attempt per owned scope.

## Record release evidence

Record the tested SHA, exact command or observation, environment, outcome, skips with reasons, unresolved risks, and who verified it. A result can carry both its environment and a CI run link.

| Evidence | What it establishes |
| --- | --- |
| Mock or fixture | UI behavior or contract examples under supplied inputs |
| Live local | Actual local service or integration behavior under the recorded setup |
| Packaged runtime | Behavior or contents of the distributable identified by version or digest |
| CI | Results of named hosted checks for a specific revision |

Reverify affected evidence when the candidate changes. Check PR state and head against the host and record the merge SHA when merged. Where no remote or PR is available, record the verified local state. Use the existing task handoff and review log. Summarize only the milestone, outstanding blocker or risk, and next action in the root handoff. Publish sanitized evidence with synthetic examples and repo-relative paths. Omit account identifiers, private paths, raw logs, and task chatter from public material. Keep credentials in the project's secret store.
