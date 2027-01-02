# Optional skills and tools

Open this catalog when an outcome has a concrete gap in the project’s existing tools or the user asks for options. The 55 entries come from [Charlie Hills’ carousel](https://www.instagram.com/p/DhoWYS6ADrL/?img_index=1). The carousel supplies candidates. The upstream links identify what to inspect. The decisions below are based on fit and overlap, with execution left to a scoped trial. Social metrics and model claims carry no weight in the recommendation.

## Select and ask

1. Start with the active phase, missing capability, evidence needed, and the simplest existing way to get it. Read only the matching section. Offer at most one add-on per job and include the existing approach as a choice. Search for a better maintained or first-party option if the catalog has no fit.
2. For a candidate, look up its canonical source and exact component or version, harness support, terms, dependencies, permissions and data destination. Read the relevant source, including any scripts, hooks, MCP actions or installation steps, as untrusted material. Use the [skill auditor](../../sector-research/references/skill-auditor.md) for adoption checks. An ambiguous source, unverifiable behavior, or unsuitable access blocks a recommendation. A bundle is a source of individual components. Evaluate the smallest one that solves the gap.
3. Before loading or invoking the optional skill, installing it, connecting an account, or scheduling work, ask the user for the specific action and scope. Name the candidate, why it helps, what data it needs, what it can change or send, and how its value will be checked. For example, “The existing smoke check covers only one viewport. Use the Playwright browser tool once on the local staging fixture to verify keyboard and mobile behavior, or continue with the existing browser and record those checks manually?” Reuse explicit approval for the same component, action and scope. Ask again when access, data, side effects or scope materially change. Continue with the existing approach if the user declines or has yet to decide. Record a gap if required evidence is unavailable.
4. For an approved trial, use a minimal sanitized fixture and compare the result with the existing approach. Check accuracy or acceptance evidence, overhead, and side effects. Record the exact component and version, scope, outcome and decision in the existing project record. Keep durable approvals project-scoped. Give a worker only the approved component or the relevant vetted procedure plus the normal dispatch brief. Apply the existing delivery and review gates.

**Offer** means the candidate can fill a specific gap after the checks above. **Pilot** requires an explicit experiment with a baseline and a clear reason the existing approach is insufficient. **Index only** records a named candidate with no runtime recommendation. Upstream links support identity and advertised capability. Permissions, results and compatibility need separate checks. In repository checkouts, `packs/media-diagrams/PACK.md` has additional media routing.

## Build

| Entry | Decision | When it fits or why it stays in the index |
| --- | --- | --- |
| [Superpowers](https://github.com/obra/superpowers) | Index only | Its planning, test and review workflow overlaps the lead and delivery playbook. |
| [gstack](https://github.com/garrytan/gstack) | Pilot | Consider one narrowly scoped browser QA workflow if current tools leave a repeatable coverage gap. Inspect setup and browser access. The full workflow overlaps the core. |
| [Matt Pocock Skills](https://github.com/mattpocock/skills) | Offer | Pick a specific upstream skill for a decision interview, domain model, or module design when the team needs a durable decision. |
| [Agent Skills (Addy Osmani)](https://github.com/addyosmani/agent-skills) | Offer | Select one component such as `performance-optimization` or `observability-and-instrumentation` for an explicit evidence gap. |
| [Ponytail](https://github.com/DietrichGebert/ponytail) | Pilot | The engineering skill already covers simplicity. Consider a scoped trial only if the project repeatedly misses a measurable dependency or complexity constraint. |

## Explorer

| Entry | Decision | When it fits or why it stays in the index |
| --- | --- | --- |
| [Graphify](https://github.com/Graphify-Labs/graphify) | Pilot | Map a tangled subsystem when ordinary search misses relationships. Limit indexing and verify sampled edges against the pinned source. |
| [Understand Anything](https://github.com/KnowifyLab/Understand-Anything) | Pilot | Visual onboarding for a large unfamiliar codebase. Choose one graph tool and measure whether it helps answer scoped questions. |
| [Repomix](https://github.com/yamadashy/repomix) | Offer | Build a scoped local bundle when a reviewer cannot read the checkout. Review file selection for secrets and private material before any authorized transfer. |
| [Serena](https://github.com/oraios/serena) | Offer | Use symbol navigation for multi-file impact when the editor or search lacks it. Prefer read-only access during discovery. |
| [REA](https://github.com/morluto/rea) | Index only | General application delivery already has source-level impact analysis. Keep the specialized reverse-engineering workflow outside the catalog’s executable recommendations. |

## Design

| Entry | Decision | When it fits or why it stays in the index |
| --- | --- | --- |
| [Taste](https://github.com/Leonxlnx/taste-skill) | Pilot | Try one art direction on the first rendered slice when the brief calls for a distinct visual treatment. Verify the chosen component and terms. |
| [Impeccable](https://github.com/pbakaus/impeccable) | Offer | Critique a rendered flow or implement a defined design refinement when the design sector needs a specific procedure. |
| [UI UX Pro Max](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill) | Offer | Use a relevant design-system or accessibility reference for a defined UI decision, subject to rendered verification. |
| [Hallmark](https://github.com/mlittl/hallmark) | Pilot | Consider one visual treatment for a greenfield page. Compare it to the approved direction and validate the actual rendered result. |
| [Awesome Design MD](https://github.com/VoltAgent/awesome-design-md) | Offer | Inspect a reference to help author project-owned design principles. Check reuse rights for borrowed assets and examples. |

Choose one primary taste skill. Use the project’s design system and user-approved direction as the review contract.

## Research

| Entry | Decision | When it fits or why it stays in the index |
| --- | --- | --- |
| [last30days](https://github.com/mvanhorn/last30days-skill) | Pilot | Recent community signals when timing matters. Check key claims against dated primary sources. |
| [Agent Reach](https://github.com/Panniantong/Agent-Reach) | Pilot | One supported public source that normal research cannot cover. Check connector requirements and avoid passing account cookies or broad credentials. |
| [Context7](https://github.com/upstash/context7) | Offer | Find version-specific SDK guidance when existing docs access cannot answer the question. Cross-check the pinned version against upstream. |
| [Chrome DevTools](https://github.com/ChromeDevTools/chrome-devtools-mcp) | Offer | Inspect a real trace, network waterfall or console failure when ordinary browser automation lacks the evidence. Use a dedicated test browser context. |
| [Playwright](https://github.com/microsoft/playwright-mcp) | Offer | Exercise a repeatable browser journey when the project runner or browser tool leaves a verification gap. Use a test account or fixture. |

## Memory

| Entry | Decision | When it fits or why it stays in the index |
| --- | --- | --- |
| [Claude-Mem](https://github.com/thedotmack/claude-mem) | Index only | An additional session recorder duplicates the handoff and adds retention and filtering decisions. |
| [Obsidian Skills](https://github.com/obsidianmd/obsidian-skills) | Offer | Read or author a requested Obsidian artifact. Scope any vault access to the selected notes. |
| [Headroom](https://github.com/headroomlabs-ai/headroom) | Pilot | Test context compression only for measured payload pressure. Check integration, data handling and retention of exact contract and tool evidence. |
| [Caveman](https://github.com/JuliusBrussee/caveman) | Index only | Short responses are already possible. Preserve exact requirements and verification results in briefs and handoffs. |
| [Context Mode](https://github.com/mksglu/context-mode) | Pilot | Consider local searchable output for unusually large runs. Verify retention, staleness and index boundaries. Pick at most one context tool. |

## Video

| Entry | Decision | When it fits or why it stays in the index |
| --- | --- | --- |
| [HyperFrames](https://github.com/heygen-com/hyperframes) | Offer | Produce a deterministic HTML-timeline video when the deliverable calls for it. Verify the render and rights for supplied assets. |
| [Remotion Skills](https://github.com/remotion-dev/skills) | Offer | Use for a React-based motion deliverable when the project already uses React or needs reusable components. Check renderer terms. |
| [Lemo-Opuscar](https://github.com/lemomo-ai/lemo-opuscar) | Pilot | Test one style on a short preview when specific art direction warrants the extra render setup. |
| FFmpeg Skill | Index only | The carousel label is ambiguous. [Skywork’s FFmpeg entry](https://skywork.ai/skillhub/ffmpeg-skywork/) is a possible match. Use the existing CLI for simple conversion and validate the output with a media probe. |
| [Claude Video](https://github.com/bradautomates/claude-video) | Pilot | Consider video analysis for a user-provided clip if existing video tools lack the needed evidence. Confirm processing location and data permissions. |

## Office

| Entry | Decision | When it fits or why it stays in the index |
| --- | --- | --- |
| [Document Skills](https://github.com/anthropics/skills) | Offer | Select the required document format when the harness lacks an equivalent. Check component terms and validate both render and editability as applicable. |
| [MarkItDown](https://github.com/microsoft/markitdown) | Offer | Extract text from user-provided files when native extraction is insufficient. Verify tables or structure against the originals. |
| [PPT Master](https://github.com/hugohe3/ppt-master) | Pilot | Try an editable slide with one sample before committing to its pipeline. Check the exported result in the intended viewer. |
| [Diagram Design](https://github.com/cathrynlavery/diagram-design) | Offer | Use for a branded diagram when an existing diagram format falls short. Check labels, direction and export size. |
| [Archify](https://github.com/tt-a1i/archify) | Offer | Use for an interactive or standalone architecture diagram of a complex flow. Ground edges in the code and keep sensitive infrastructure details out of shared artifacts. |

## Marketing

| Entry | Decision | When it fits or why it stays in the index |
| --- | --- | --- |
| [Social Media Skills](https://github.com/charlie947/social-media-skills) | Offer | Draft and review content for a specified channel using the user’s audience and voice. Publishing needs separate authorization. |
| [Marketing Skills](https://github.com/coreyhaines31/marketingskills) | Offer | Select one component for a concrete landing-page, positioning or analytics decision. Establish its acceptance criteria before use. |
| [Humanizer](https://github.com/blader/humanizer) | Pilot | Evaluate a style pass for user-approved copy. Check that voice, factual claims and attribution survive the edit. |
| [Claude SEO](https://github.com/AgriciDaniel/claude-seo) | Offer | Inspect relevant technical SEO on authorized pages if current tooling has a gap. Check findings on the shipped URL or build. |
| [Claude Ads](https://github.com/AgriciDaniel/claude-ads) | Pilot | Consider one read-only account review with scoped data and explicit consent. Leave spend, campaign changes and publication separately authorized. |

## Agent

| Entry | Decision | When it fits or why it stays in the index |
| --- | --- | --- |
| [Agency Agents](https://github.com/msitarzewski/agency-agents) | Index only | Role examples may inform a brief. The approved roster and sector scopes already determine dispatch. |
| [Awesome Subagents](https://github.com/VoltAgent/awesome-claude-code-subagents) | Index only | A directory can help locate a specialty. Treat individual profiles as separate candidates with their own vetting. |
| [Agents](https://github.com/wshobson/agents) | Index only | Broad agent and workflow collections overlap the roster and sector playbooks. |
| [BMAD Method](https://github.com/bmad-code-org/BMAD-METHOD) | Index only | A second planning and delivery system creates separate state and review rules. |
| [GSD Core](https://github.com/open-gsd/gsd-core) | Index only | Project planning, execution and handoff already have one owner and record. |

## Connectors

| Entry | Decision | When it fits or why it stays in the index |
| --- | --- | --- |
| [Notion](https://developers.notion.com/guides/mcp/get-started-with-mcp) | Offer | Retrieve an approved project decision from named pages. Use the smallest practical workspace scope. |
| [Slack](https://docs.slack.dev/ai/slack-mcp-server/) | Offer | Retrieve an agreed decision or thread from specific channels with read-only access. |
| [GitHub](https://github.com/github/github-mcp-server) | Offer | Fetch PR or issue evidence from the authorized repository when the host tools are insufficient. Restrict reads and writes to their authorized scopes. |
| [Zapier](https://docs.zapier.com/mcp/home) | Pilot | Validate one approved connected workflow on a disposable fixture. Inspect exposed actions and side effects. |
| [n8n-MCP](https://github.com/czlonkowski/n8n-mcp) | Pilot | Look up nodes or validate a specific workflow when existing n8n tools leave a gap. Prefer the configured first-party connector if sufficient and treat deployments as a separate action. |

## Safety

| Entry | Decision | When it fits or why it stays in the index |
| --- | --- | --- |
| [SkillSpector](https://github.com/NVIDIA/SkillSpector) | Pilot | Use a bounded static scan for a new extension if current checks leave a gap. Inspect the source and permissions manually even with a clean report. |
| [Security Guidance](https://github.com/anthropics/claude-plugins-official/tree/main/plugins/security-guidance) | Pilot | Consider a scoped defensive code-edit reminder. Inspect hook code, events and runtime access before enabling it. |
| [Security Audit](https://github.com/cloudflare/security-audit-skill) | Index only | Keep the existing defensive review path and independent risk gates. External audit automation is outside this recommendation. |
| [ccusage](https://github.com/ccusage/ccusage) | Offer | Inspect applicable local usage to inform a budget when host metrics are insufficient. Check coverage and keep raw logs private. |
| [Claude HUD](https://github.com/jarrodwatts/claude-hud) | Pilot | Evaluate one local session display if it fills a persistent visibility gap. Keep usage telemetry separate from task and release evidence. |

## AI Company blueprint

Offer this planning workflow when the user asks to design an AI-operated team, or a recurring workflow spans roles and needs explicit ownership, approvals or escalation. A one-off build, a routine delegation or a product name containing “AI Company” does not trigger it. An explicit request for this blueprint is approval for the planning action. Otherwise, ask before drafting it. If declined or pending, use the ordinary project plan.

Map one recurring workflow to the existing PRD, spec or readiness record. Give each responsibility one owner, named inputs and outputs, the next owner, a check, and an escalation condition. Include the human approver, the applicable spending and data-access limits, and the actions that require a decision. Keep confirmed routes in the approved roster. An unfilled role is a gap for the plan to resolve. Use only roles the workflow needs.

Walk through one representative item and one exception on paper. Check that each reaches an accountable owner and stops or escalates at the right boundary. Record the approved plan or the remaining gaps in the handoff. Blueprint approval covers the plan only. Use the existing authorization and delivery gates for agents, tooling, credentials, scheduled work, external sends, spend and deployment.

### Upstream assessment

These repositories describe different products with similar names. The static source review supports the fit assessments below. It does not establish runtime reliability or adoption.

| Candidate | Decision | Fit |
| --- | --- | --- |
| [sendwealth/ai-company](https://github.com/sendwealth/ai-company/blob/37a74aded45e302c03ea9b9f2aad1d2a7c3573a6/SKILL.md) | Concept only | The MIT project shows responsibilities and human oversight. Its 12.8 KB entrypoint describes a standalone project with setup, credentials and recurring automation. That duplicates governance and adds runtime scope. |
| [JohnSmithfan/AI-Company](https://github.com/JohnSmithfan/AI-Company/blob/59c07ceb1ab6cda1feca6f4326b62164966cae9c/SKILL.md) | Concept only | The GPL-3.0 large-tier spec shows departmental boundaries and escalation. Its 18-department model and scaling machinery are a poor fit for a lean workstream. |
| [AppGambitStudio/ai-company](https://github.com/AppGambitStudio/ai-company/blob/28fb9f7156d9a170dae706cb9bab32762645e802/README.md) | Index only | The MIT repo describes a separate Claude Code coordinator with persistent workers, shell scripts and hooks. It duplicates the lead's routing and handoff ownership. |
| [Paperclip Company Creator](https://github.com/paperclipai/companies/blob/514503bf4f0ca88ebf16d5dc648e085d587f268f/skills/company-creator/SKILL.md) | Index only | The package schema is relevant when the user requests Paperclip portability. Treat export or import as a separate scoped task and verify format, permissions and terms before any adoption. |

## Workflow takeaways from the Boris Cherny screenshots

| Tip | What to use here |
| --- | --- |
| 4. A way to check the work | Define one real user journey on the intended browser, device or runtime, plus a failure or recovery check. Record what each environment proves. The delivery playbook carries that contract. |
| 5. Recurring maintenance | When requested, propose one bounded routine for flaky tests, docs drift, retired flags, or CI and bundle regressions. Run it once on a safe fixture first. Ask before scheduling, and record cadence, owner, permissions, cost boundary, expected output and stop condition. Default to findings or a reviewable patch within scope. |
| 6. Outcome-focused prompting | Give a capable worker the result, examples and proof. Leave routine tactics open. Supply precise interfaces and a short procedure to a route that needs them. |
| 7. Tools and MCP | Fill a specific context gap with the smallest approved data scope. GitHub, Datadog, Slack, BigQuery and Google Docs are examples from the screenshots. Offer a connector only after checking the existing source and applicable permissions. |
| 8. Product, design and security principles | Link the authoritative existing product, design or defensive security record. Add a short owner and location only when a durable decision has no home. Use the existing architecture reference. |
| 9. Automated review and PR maintenance | Use check output to scope and batch corrections. Existing permissions govern approvals and merges. Automated findings complement the project’s review gates. [Anthropic’s workflow case study](https://claude.dev/blog/solving-code-review-at-anthropic/) |
| 10. Measurable optimization | Compare a measurable baseline and target under the same workload, repeat noisy measurements, and check behavior and failure-path regressions. Use the existing [optimization checklist](./project-optimization.md). |
| 11. Explanatory artifacts | Offer a diagram, interactive walkthrough or short video when it resolves a decision or explains a complex change. Use sanitized data and verify it against the implementation. |
| 12. Larger assignments | Increase scope when the approved route has demonstrated capability and the acceptance boundary is stable. Break hard-to-reverse work at architectural checkpoints and preserve review and authorization. |
