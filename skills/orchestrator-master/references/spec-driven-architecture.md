# Spec-driven architecture and delivery

Use this reference when planning a new product or a feature that changes several system boundaries, or when a recurring integration failure needs a structured investigation.

## Put decisions where workers can find them

Start with the user journey, measurable outcome, failure that would block delivery, and explicit exclusions. Identify decisions that change the architecture or user experience and resolve those before dispatch. Record the agreed design in the existing project files.

| Context from the case study | Where it belongs in AI Orchestrator Master |
| --- | --- |
| Product overview, user journey, success criteria and exclusions | Existing PRD or project brief. Put the release checks and negative control in `.t3/PROJECT_READINESS.md`. |
| Service responsibilities, shared schemas and system invariants | `.t3/specs/ARCH_CONTRACTS.md` or the project's existing architecture document. Link to the owning record from the brief. |
| Code standards and workflow rules | Applicable `AGENTS.md`, scoped rules, and repository configuration. Link to the relevant rule when delegating. |
| Theme, interaction states and visual acceptance criteria | `DESIGN.md` or the existing design spec. Verify the first rendered slice and confirm that components consume the chosen tokens. |
| Feature scope and progress | Use the worker brief in the [delivery playbook](./delivery-playbook.md), the task handoff, and the current milestone in `.t3/HANDOFF.md`. |

## Lock shared contracts before splitting work

1. **Trace the user journey across components.** Identify who owns the data and state at each boundary, when access is checked, and what callers observe on denial, timeout, or partial failure. Write down the behavior that must hold across releases and the check that will prove it.
2. **Sequence prerequisites.** Prove the producer and consumer agree on the contract before connecting them. A UI slice can use fixtures to settle layout and interaction. A collaboration or artifact feature should prove access controls before wiring real rooms or downloads. Parallel workers need stable interfaces and disjoint file ownership.
3. **Choose infrastructure by evidence.** Use the [optimization checklist](./project-optimization.md) to compare simpler options with queues, realtime services, or private object storage. Use a background job when the measured workload or request budget requires it. Specify submit, status, completion and failure paths, who can observe each run, and how retries avoid duplicate writes. Where metadata points to a separate private artifact, verify authorization and project ownership at download, then check failure and cleanup when either write fails.
4. **Treat model output as input to the application.** When an AI feature proposes changes, validate the typed output, verify permissions against current state, and commit through the same domain rules as other callers. Verify stale state, duplicate delivery, bad output, quota exhaustion, and provider unavailability where applicable. Add only the mechanisms the selected system needs.
5. **Verify one integrated journey early.** Include the permitted path, a denial or failure path, and any retry or concurrency behavior the design relies on. Record mock, live, clean-build and hosted evidence separately. Require the existing independent review gate for material trust, data, or contract risks.

## Triage one integration failure

Keep a short, sanitized issue entry in the existing task handoff or a verified Git-ignored record. Record expected and observed behavior, a minimal reproduction, tested revision, environment, affected files, and the evidence that distinguishes plausible causes. Redact tokens, authenticated URLs, customer data, and sensitive screenshots before storing or sharing them. If a credential was exposed, follow the owning team's revocation or rotation process and verify the replacement. [GitHub secret-scanning guidance](https://docs.github.com/en/code-security/concepts/secret-security/secret-scanning)

Check the actual dependency version, config, and official documentation for the failing boundary. Give the worker the exact source section or reviewed project-local skill when it materially helps. Determine the focused fix and the check that would have caught it. Retest the failing path and the nearest affected behavior before closing the issue. For a clean-build failure, reproduce with the committed lockfile, matching package-manager version and configuration, and required code generation. Record any intentional dependency change in the reviewable diff. [npm clean install](https://docs.npmjs.com/cli/v11/commands/npm-ci/)

## Case study from the shared Gemini chat

The chat analyzes JS Mastery's Ghost AI walkthrough and then drafts a cross-provider skill for spec-driven development. The case concerns a shared diagram editor with authentication, a realtime canvas, background AI work, and generated Markdown exports. The chat reports the implementation sequence and debugging outcomes below. The vendor-specific cases are historical examples whose current behavior depends on the installed versions. [Referenced walkthrough](https://www.youtube.com/watch?v=14RP8liACqo)

| Reported build units | Workflow lesson |
| --- | --- |
| 1–2. Design tokens and editor shell | Wire tokens into the runtime before expanding the UI. Test keyboard focus when a panel is hidden. Keep the component contract aligned with what the implementation actually needs. |
| 3. Identity and sign-in | Check the installed framework convention and explicitly verify protected and public routes. Use a rendered reference when tuning auth layouts. The chat reports an auth token appearing in a tracked debug note, which makes redaction and credential response part of the debugging procedure. [Next.js Proxy documentation](https://nextjs.org/docs/app/api-reference/file-conventions/proxy) · [Clerk route protection](https://clerk.com/docs/reference/nextjs/clerk-middleware#protecting-routes) |
| 4–7. Mock dialogs, schema, CRUD and UI wiring | Confirm empty and error states before connecting the data layer. Specify ownership and validation in the route contract. Keep failed mutations visible to the user. Test names that yield an empty identifier. Keep the UI and API moving against the same input and error contract. |
| 8–11. Guarded workspace, sharing, room auth and base canvas | Prove workspace membership, then connect the realtime room. Test owners, members, and nonmembers. Locate the canonical schema for collaborative state before both UI and automation write to it. [Liveblocks access-token permissions](https://liveblocks.io/docs/authentication/access-token/nextjs) |
| 12–18. Drag and drop, shapes, editing, palettes, edges, shortcuts and starter templates | Check the integration adapter's supported mutation path first when a visual event appears to fire but state stays unchanged. Verify one edit yields one state update and one undo entry. Test keyboard and pointer flows, active editing, and focus in the actual canvas. |
| 19–21. Presence, AI sidebar shell and autosave | Verify presence across two clients and keep ephemeral activity distinct from persisted content. Test initial save, repeated save, component remount, and failure. The demo kept metadata in SQL and larger outputs in private storage. Choose that split only when load or artifact behavior warrants it. [Private Blob storage](https://vercel.com/docs/vercel-blob/private-storage) |
| 22–26. Job trigger, AI mutations, presence, feeds and live UI | Verify the worker can run and report status before attaching the UI. The chat reports quota failures, an unavailable model, schema mismatch, and subscription initialization before credentials were ready. Exercise these separately. Use typed commands or validated structured output where supported, and prove that retrying a task cannot repeat its intended effect. [Trigger.dev idempotency](https://trigger.dev/docs/idempotency) |
| 27–29. Generate, persist, preview and download specifications | Validate the source data and its revision, record generation outcome, and verify authorized delivery. Check preview and download across the integrated journey. Treat generated specs as drafts until project acceptance checks pass. |
| Deploy and review | The chat describes automated review surfacing accessibility, error handling, and state bugs, and deployment exposing install and generated-client differences. Feed independently verified issues through the existing review gates. Use a clean build with pinned inputs, scoped environment settings, and a target smoke test before release. |

The conversation's skill draft includes one entrypoint, on-demand references, a feature spec template, and optional Codex metadata. This project already packages portable entrypoints and references and already has a worker brief that binds scope and evidence. The reusable addition is this integration checklist. Use the standard for package structure, the supported installers for provider paths, and the repository's skill-auditor workflow for activation and behavior tests. [Agent Skills specification](https://agentskills.io/specification)
