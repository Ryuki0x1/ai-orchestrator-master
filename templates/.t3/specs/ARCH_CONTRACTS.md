# Architecture & Shared Contracts (`.t3/specs/ARCH_CONTRACTS.md`)

> **Do Not Hallucinate:** Workers must implement against these exact endpoints, schemas, types, and env vars. Propose changes via the Orchestrator before breaking any contract.

## 1. Module & Directory Placement Map
- `[dir/module]` — `[Responsibility & ownership boundary]`

## 2. API Endpoints & Schemas
- `[METHOD /route]` -> Request schema -> Response / Error contract

## 3. Shared Types & Database Tables / Migrations
- `[Table / Type name]` — `[Columns / invariants / indexes]`

## 4. Environment Variables & Config Keys
- `[VAR_NAME]` — `[Purpose, required/optional, sample non-secret format]`

## 5. Verification Commands (Exact)
- **Lint:** `[...]`
- **Typecheck:** `[...]`
- **Unit / Integration Tests:** `[...]`
- **Build:** `[...]`

## 6. Cross-component invariants (when applicable)

| Boundary | Data or state owner | Required behavior and failure outcome | How to verify |
| --- | --- | --- | --- |
| [Producer → consumer] | [Owning component] | [Contract, permission or retry behavior] | [Allowed and denied or degraded cases] |
