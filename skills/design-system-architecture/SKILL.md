---
name: design-system-architecture
description: >-
  Structure or audit a UI codebase and design system for coding-agent reliability: router-style AGENTS.md with golden examples, fast lint-enforced import/token/style boundaries, colocated typed docs, and pragmatic vertical UI layering. Use when setting up, refactoring, or auditing a component library or frontend architecture.
---

# Design System Architecture (Agent-Friendly)

Design a UI codebase so coding agents produce consistent, on-system code by default—relying on deterministic tooling and colocated examples rather than long prose rules.

## 1. Router-first `AGENTS.md` + golden examples

Keep `AGENTS.md` short and task-routed instead of writing a 500-line manual:

- Map each common task ("add a component", "add a token", "build a feature view") to **one short guide** and **one canonical working example** in the repo.
- Keep golden examples small, current, and representative; update them whenever conventions change.

## 2. Enforce invariants in a fast linter, not prose

Move every repeatable rule into a fast linter (`oxlint`, ESLint, Stylelint) so agents get instant red/green feedback instead of guessing:

- **Import boundaries:** enforce strictly downward dependencies (`features -> blocks -> components -> primitives -> tokens`). Block domain/SDK/API imports inside `primitives/`, `components/`, and `blocks/`.
- **Token discipline:** flag raw hex colors, ad-hoc spacing/radii/z-index values, and magic font sizes outside token files.
- **Style placement:** enforce where styles live (e.g., colocated `*.styles.ts` or scoped CSS modules) and disallow stray inline styles or unscoped global overrides.

## 3. Clean vertical layering (adopt by scale)

Separate concerns into clear layers, while avoiding unnecessary ceremony on small repos:

1. **`tokens`** — single source of truth for color, spacing, typography, radii, elevation, and motion. Prefer statically analyzable tokens (CSS custom properties or StyleX) so cascade/specificity stays predictable.
2. **`primitives/`** — headless behavior only (focus management, keyboard navigation, dismissal, ARIA). **Default to wrapping battle-tested headless libraries** (Base UI, Radix, React Aria) rather than hand-rolling focus/a11y unless strict bundle, Shadow DOM, or zero-dependency constraints require custom primitives.
3. **`components/`** — styled design-system components composing primitives, tokens, and variants (`dialog.tsx`, `dialog.styles.ts`, `dialog.parts.ts`).
4. **`blocks/`** — reusable multi-component compositions (confirmation dialog, empty state, filter bar) with zero domain logic.
5. **`features/`** — domain-connected screens and workflows. Keep small/medium features compact; **only** split a feature into `model` / `controller` / `view` / `messages` / `styles` when scale, i18n, embeddable SDK boundaries, or unit-test isolation genuinely justify the 5-file indirection.

## 4. Colocated, typed docs (`*.doc.ts`)

Keep component documentation beside the code in one typed file (e.g., `dialog.doc.ts`) that feeds both human docs and agent-readable Markdown:

- Type-check examples and prop tables against the component's real props/variants so docs fail CI when they drift.
- Keep the doc schema minimal—never turn `.doc.ts` into a heavy custom DSL that agents trip over more than the component itself.

## 5. Rollout priority (highest ROI first)

When retrofitting an existing repository, apply in this order:

1. **Lint rules** for import boundaries, token usage, and style placement.
2. **`AGENTS.md` router** pointing to 1 golden example per layer.
3. **Colocated typed docs** for core components.
4. **Layer cleanup** (extracting tokens, separating headless behavior from styled components, trimming domain leaks).
