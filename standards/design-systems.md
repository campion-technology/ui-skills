# Unified Design-System Baseline

Synthesized from six canonical systems so coding agents follow concrete rules instead of vague adjectives ("make it look premium"):

- **Apple Human Interface Guidelines** — clarity, deference, typography legibility, native hierarchy, accessibility
- **Microsoft Fluent 2** — 4px spatial base unit, semantic design tokens, subtle elevation layers
- **Ant Design** — 24-column grids for dense dashboards and operational layouts
- **Google Material 3** — adaptive/responsive breakpoints and state-layer feedback
- **Atlassian Design System** — 8px spacing rhythm, whitespace grouping, scannable tables
- **IBM Carbon** — strict token architecture, modular 16-column/grid discipline, high-contrast data clarity

## 1. Token architecture (never mix scales)

Keep three clean layers — never scatter raw hex values or ad-hoc pixel numbers across components:

1. **Primitive tokens** — raw values (`--space-2: 8px`, `--radius-md: 8px`).
2. **Semantic tokens** — intent (`--surface-canvas`, `--surface-card`, `--text-primary`, `--border-subtle`, `--accent`).
3. **Component tokens** — scoped overrides only when a component diverges (`--button-radius`, `--sidebar-width`).

## 2. Spacing scale & proximity

Pick one base unit (**4px** micro-adjustments, **8px** rhythm) and stick to it everywhere:

| Token | Value | Use |
|---|---|---|
| `--space-1` | `4px` | Icon-to-label gap, tight inline padding |
| `--space-2` | `8px` | Related control gap, compact cell padding |
| `--space-3` | `12px` | Form field padding, list item gap |
| `--space-4` | `16px` | Card padding (compact), element separation |
| `--space-6` | `24px` | Card padding (default), sibling group gap |
| `--space-8` | `32px` | Section padding, major pane gap |
| `--space-12` | `48px` | Page section breaks |

**Proximity rule:** distance *between* groups must be at least `1.5×–2×` the distance *within* a group. Group related elements by spacing first, before reaching for borders or boxes.

## 3. Grids & responsive layout

- **Reading surfaces** (docs, long prose, editorial layouts): single primary column, `60–75ch` max measure (`< 80ch`).
- **Operational apps & dashboards**: fixed sidebar `240–260px` (collapsing cleanly below `1024px`), `12`- or `24`-column content grid with consistent `16px` or `24px` gutters. For data-dense dashboards, prefer a **hairline-pane layout** (flat canvas split by `1px` structural dividers into top bar, sidebar, KPI strip, primary column, and optional right rail, with consistent `20–24px` pane padding) over wrapping every widget in floating shadow cards.
- **Desktop operational density (pointer devices)**: size dense tool controls for a mouse rather than mobile touch — `48–52px` top bar, `28–32px` sidebar nav items and primary buttons, `24px` inline secondary and segmented controls, `20px` status badges, and `40px` data table rows. Keep the `4/8px` spacing scale (`--space-1` through `--space-6`).
- **Responsive breakpoints**:
  - Compact / mobile: `< 640px` (single column, touch targets `>= 44×44px` — override the compact desktop heights above on touch viewports)
  - Medium / tablet: `640px – 1024px` (drawer nav, 2-column max)
  - Expanded / desktop: `> 1024px` (persistent nav, multi-pane workspace)
- Avoid horizontal overflow at `375px` and `1280px`; test both.

## 4. Typography

- Use **one** typeface family, or **two clearly distinct** families (e.g., editorial serif + restrained sans, or sans + mono for tabular data). Never mix two similar sans-serifs.
- **Body size**: `14–16px` (`15–16px` for reading, `14px` for dense operational UI). Line-height `1.45–1.6` for sans, `1.55–1.75` for serif.
- **Headlines**: tight tracking (`-0.02em` to `-0.03em`), tighter line-height (`1.1–1.25`), and `text-wrap: balance` to prevent orphan words.
- **Data & numbers**: always use `font-variant-numeric: tabular-nums` in tables, prices, counters, and timestamps so columns align and live values do not jitter.
- Never use `Segoe UI` / `Arial` / `Trebuchet MS` as a lazy stack when system UI (`system-ui, -apple-system, ...`) or project fonts are available.

## 5. Color, contrast & elevation

- **Accessibility floor (WCAG AA)**:
  - Normal text: `>= 4.5:1` contrast ratio
  - Large text (`>= 18px` bold or `>= 24px`) and UI controls/borders: `>= 3:1`
- **Dark mode**: do not invert lightness blindly. Lower saturation on accents, elevate surfaces by stepping background luminance slightly lighter (`#0f1115` → `#161920` → `#1e222b`), and keep hairlines subtle (`rgba(255,255,255,0.08)`).
- **Elevation**: prefer a 1px hairline border + soft, low-alpha shadow (`0 1px 2px rgba(0,0,0,0.05), 0 4px 12px rgba(0,0,0,0.06)`) over heavy blurs or glowing borders.
- **Radii**: keep consistent by nesting — outer radius `= inner radius + padding` (typically `6–8px` for controls, `8–12px` for cards). Avoid `20px+` pill-everything in operational tools.

## 6. Accessibility non-negotiables

- Visible `:focus-visible` ring on every interactive control (`outline: 2px solid ...; outline-offset: 2px`). Never `outline: none` without a replacement.
- Keyboard navigation works end-to-end (Tab order, Enter/Space activation, Escape closes dialogs/popovers, Arrow keys in menus/tabs).
- Semantic HTML (`<button>`, `<a>`, `<nav>`, `<main>`, `<label for>`), never clickable `<div>`s.
- Honor `prefers-reduced-motion: reduce` and `prefers-color-scheme`.
