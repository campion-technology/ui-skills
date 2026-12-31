---
name: ui-craft
description: >-
  Build intentional, high-craft UI without generic AI slop while respecting the active project's design system and brief. Use when building or polishing visible frontend interfaces.
---

# UI Craft

Build visible interfaces with deliberate hierarchy, restrained motion, and complete states. Optional deep-dive references and drop-in CSS utilities live in `standards/` and `css/` in this repository.

## 0. Brand & design-system precedence (mandatory)

Before touching styles or layout, inspect the repository's existing design system, tokens, components, and explicit brief:

- **Existing brand or design system:** follow the project's established tokens, radii, typography, and component patterns first. Refinement preserves existing identity; only a deliberate redesign replaces it.
- **Greenfield / open brief:** lock a compact token spec before writing markup, and reach for `css/tokens.css`, `css/micro-interactions.css`, or `css/gradients.css` when helpful.

## 1. Ground the surface before coding

1. **Reuse first:** match adjacent screens, existing tokens, components, and copy vocabulary before adding anything new.
2. **Classify the surface mode:**
   - **Operate** (dashboards, editors, forms) — open inside the task; optimize for scan speed and clarity.
   - **Read** (docs, articles, books, long-form) — `60–75ch` measure, disciplined typographic rhythm, quiet chrome.
   - **Persuade** (landing pages, pricing) — 3-second clear offer, real evidence, one memorable visual moment.
   - **Experience** (portfolios, showcases) — artifact leads, chrome recedes.
3. **Lock a compact spec** (for greenfield pages): primary user action, 4–6 named colors, 1–2 typefaces + roles, one `4/8px` spacing scale, and explicit defaults to avoid.

## 2. Build to the craft floor

- **Layout & accessibility:** one `4/8px` spacing scale, same container width across sibling pages/tabs, exact grid-line alignment, proximity grouping before borders, one primary button per screen, controls placed next to what they change, full-row click targets on lists, never nest modals, keep active filters in the URL, `>= 4.5:1` text contrast (`>= 3:1` controls), visible `:focus-visible` rings, semantic HTML, full keyboard navigation.
- **Anti-slop discipline:** skip default purple gradients, unprovoked warm-beige clichés, grid backgrounds, colored left borders, glassmorphic panels, ALL-CAPS eyebrows, `01/02/03` non-sequences, card-wrapped key-value lists, emoji-as-icons, sparkles (`✨`) icons, fake live dots, drawn fake photos, and greeting banners ("Good morning, Dave! 👋"). Reserve badges and color for exceptions/meaning; reuse one component per control type; use fewer font sizes and one consistent date/number format.
- **Motion gate:** 0ms on 100+/day and keyboard actions; stop fading every section in on load; animate only GPU `transform`/`opacity`; never `scale(0)`, `ease-in`, or `transition: all`; keep everyday UI `<= 300ms` using `cubic-bezier(0.23, 1, 0.32, 1)`; always ship `prefers-reduced-motion` and `@media (hover: hover) and (pointer: fine)`.
- **Micro-interactions:** tactile press feedback (`scale(0.97)` over `100–150ms`), inline button save states with fixed `min-width`, no toast for obvious state changes (like flipping a toggle), Undo over confirm dialogs for reversible actions, on-blur validation (clear on input), `text-wrap: balance` on headings, `text-wrap: pretty` on body copy, `tabular-nums` on numbers, one cohesive loading skeleton with reserved image heights (zero layout shift), scroll-edge fades, blurry-to-sharp media reveals, and forgiving input parsing.
- **Copy & states:** plain active verbs, consistent action vocabulary across the whole flow, actionable non-apologetic errors, and real empty/loading/error/filtered states.
- **Perceived speed & architecture:** for async/networked flows, pair with `perceived-performance` (`standards/perceived-performance.md`); when setting up or refactoring a component library, pair with `design-system-architecture`.

## 3. Pre-ship check

Inspect rendered output at mobile (`375px`) and desktop (`1280px+`), exercise keyboard navigation and the main action, and cut one unnecessary border, label, or transition before finishing.
