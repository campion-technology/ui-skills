---
name: ui-review
description: >-
  Read-only UI critique and anti-slop audit ranked by layer (Brand conformance, Conceptual, Structural, Visual, Motion/Accessibility). Reports concrete defects and smallest high-leverage fixes without editing code.
---

# UI Review (Read-Only)

Audit an existing screen, component, or diff for design-system drift, AI-slop convergence, hierarchy flaws, missing states, and motion/accessibility defects. Make zero code edits unless the user explicitly asks to fix findings afterward. Optional reference standards live in `standards/` in this repository.

## 1. Respect brand precedence first

Check the project's existing tokens, components, and stated aesthetic direction before flagging anything:

- Judge conformance against the project's own brand standards, design tokens, and explicit brief.
- Flag genuine brand violations, functional flaws, or AI convergence — never push personal taste.
- A clean audit ("no material issues") is a valid result.

## 2. Audit deepest layer first

Rank findings strictly in this order so surface tweaks never mask deeper failures:

1. **Brand conformance (when branded):** unapproved radii, off-palette accents, inconsistent typography/elevation, or leaked internal jargon.
2. **Layer 3 — Conceptual (Product truth & states):** hollow headlines, greeting banners ("Good morning! 👋"), fake metrics, abstract placeholder visuals or drawn fake photos, dashboards hidden behind marketing heroes, missing empty/loading/error/filtered/disabled states, filters not persisted in the URL, vague verbs ("Submit"), or inconsistent flow vocabulary.
3. **Layer 2 — Structural (Composition & hierarchy):** buried primary action, multiple competing primary buttons, disconnected controls far from what they change, nested modals, tiny row `View` buttons instead of full-row click targets, inconsistent page widths or mixed sibling control types, arbitrary 3-box/bento/KPI grids, card-wrapping everything instead of proximity grouping, misaligned edges, cramped inner scrollbars, or redundant subtitles/totals.
4. **Layer 1 — Visual (Surface tells & contrast):** contrast below WCAG AA (`4.5:1` text / `3:1` controls), broken dark-mode surface steps, mixed spacing scales, unrequested purple gradients or default warm-beige clichés, grid backgrounds, colored left borders, glassmorphism, ALL-CAPS eyebrows, emoji-as-icons or sparkles (`✨`) icons, fake live dots, status badges on normal/non-exception rows, too many font sizes, mixed date/number formats, decorative icon pills, missing `tabular-nums` or `text-wrap: balance`.
5. **Motion, perceived speed & interaction defects:** animations on 100+/day or keyboard actions, fading every section in on load, toasts for obvious visual state changes (like toggles), layout shift from unreserved media/async heights or scattered spinners instead of one skeleton, white flashes on navigation or unvirtualized `100+`-row lists (see `perceived-performance`), `transition: all`, `ease-in`, `scale(0)`, layout-thrashing properties (`width`/`height`/`top`/`left`), durations `> 300ms` without cause, missing `prefers-reduced-motion`, unguarded touch `:hover`, missing `:focus-visible`, or jumpy buttons/controls.

## 3. Report format

Return only high-signal findings (no padding):

- **Surface mode & design system:** Operate / Read / Persuade / Experience · existing system or greenfield
- **Findings by layer:** file/selector/screenshot location, what fails, and the smallest concrete fix
- **What works:** 1–2 elements to preserve during edits
- **Verification gaps:** states or viewports not checked live
