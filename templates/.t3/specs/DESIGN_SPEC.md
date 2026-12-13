# Design & UX Specification (`.t3/specs/DESIGN_SPEC.md`)

- **Owner:** `sector-design`
- **Brand Token File:** `[Optional: ./DESIGN.md]`
- **Design Stack:** `impeccable` + `web-design-guidelines` *(+ `design-mobile-apps` if mobile)*
- **Status:** `DRAFT` | `LOCKED`

## 1. Aesthetic Direction & Anti-Slop Guardrails
- **Visual Direction:** `[Intentional palette, typography pairing, layout hierarchy]`
- **Explicitly Avoided:** `[Generic templates, purple/pink SaaS defaults, unnecessary badge pills]`

## 2. Core Flows, Layout & Responsive Breakpoints
- **Primary Views / Routes:** `[...]`
- **Breakpoints:** Mobile (`<640px`), Tablet (`640–1024px`), Desktop (`>1024px`)

## 3. Complete UI State Matrix
| Surface / Component | Loading | Empty | Error | Success / Interactive |
| :--- | :--- | :--- | :--- | :--- |
| `[e.g., Dashboard]` | `[Skeleton]` | `[Guided CTA]` | `[Retry banner]` | `[Keyboard + focus states]` |

## 4. Accessibility & Visual QA Gate
- WCAG AA contrast, semantic landmarks, full keyboard navigation, `prefers-reduced-motion`.
- Verified visually via `[preview_* / agent-browser / device_screenshot]`.
