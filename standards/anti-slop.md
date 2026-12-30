# Anti-Slop Design Standard

AI design slop is statistical convergence: without specific constraints, models sample the mean of SaaS templates. Fixing only colors or fonts after the fact is cosmetic. Prevent convergence before building, and audit from the deepest broken layer upward.

## 1. Pick the surface mode first

Scale ambition and visual restraint to what the user is doing on *this* screen:

| Mode | Examples | What wins |
|---|---|---|
| **Operate** | Dashboards, admin tools, editors, forms | Scannability, speed, dense clarity, familiar controls, zero hero fluff |
| **Read** | Docs, articles, books, long-form prose | Measure (`60–75ch`), typographic rhythm, quiet chrome, zero distraction |
| **Persuade** | Landing pages, marketing, pricing | Clear 3-second offer, real product evidence, one memorable visual moment |
| **Experience** | Portfolios, galleries, showcases | The artifact dominates; navigation and UI chrome recede |

**Brief precedence:** an explicit brief or existing project design system (design tokens, component library, user aesthetic direction) always overrides anti-slop warnings. Refinement preserves existing identity; only a deliberate redesign replaces it.

## 2. Pre-generation brief (before writing code)

For any new customer-facing page or greenfield app (skip for throwaway mocks), lock down five concrete choices *before* writing markup:

1. **Primary job & audience** — what exact decision or action does the user take here?
2. **Real content / evidence** — real screenshots, real metrics, real workflows (never invented testimonials or fake sparklines).
3. **One dominant visual idea** — spend boldness in *one* place; keep everything around it disciplined.
4. **Compact token spec** — 4–6 named hex colors, 1–2 typefaces with roles, single spacing scale, alignment choice.
5. **Explicit anti-patterns to avoid** for this surface.

## 3. Audit by layer — deepest first

When reviewing an existing screen, rank issues by layer (never repaint a hollow page before fixing Layer 3 and Layer 2):

### Layer 3 — Conceptual (Product truth & copy)
- **Hollow hero claims** ("Build the future of work", "Operational clarity without the clutter") → replace with concrete user outcome.
- **Greeting banners** ("Good morning, Dave! 👋 Here's what's happening today.") → skip the greeting and open directly with the work ("5 repairs today").
- **Abstract or fake demo visuals** (floating blurred cards, meaningless charts, hand-drawn SVG/gradient fakes where a real photo belongs) → show real product state, real photography, or live interactive output.
- **Missing real states** → verify empty, loading (one cohesive skeleton rhythm, reserved media heights so nothing shifts), error, filtered (`2 of 8`), disabled, and permission-denied states exist.
- **Wrong starting point** → operational dashboards should open *inside the task*, not behind a marketing hero.
- **Ephemeral filter state** → keep active filters, search, and tabs in the URL so reload, back navigation, and sharing work.

### Layer 2 — Structural (Composition & hierarchy)
- **Default 3-box feature grid / bento grid / KPI row** used regardless of content → match layout to the actual comparison or workflow.
- **Card-wrapping everything** → not every list or key-value block belongs inside a bordered rounded card; use spacing and alignment first.
- **Nested modals** → never open a modal from inside another modal (or stack a confirm dialog on top); use inline controls, drawers, or popovers.
- **Disconnected controls & buried actions** → put controls next to what they change (avoid detached "Quick actions" boxes), make full list rows clickable instead of tiny right-edge `View` buttons, and keep **one** primary button per screen.
- **Inconsistent shell & alignment** → keep every page/tab the same container width, align labels/inputs/buttons to exact shared grid lines, reuse one component for identical control types (don't mix toggle + checkbox + dropdown for sibling booleans), and avoid cramped inner scrollbars.
- **Duplicate chrome** → remove redundant subtitles, wrapper boxes, or repeated counts (`All 8` next to an 8-item list).

### Layer 1 — Visual (Surface tells)
Avoid these defaults *unless explicitly requested by the brief*:
- Default purple/indigo gradient washes, neon glows, or default warm-beige + serif + terracotta ("beige is the new AI slop") when the brand doesn't call for it
- Decorative grid/dot-paper backgrounds behind content
- Colored left-border strips on cards or rows
- Floating glassmorphism panels in operational apps
- Oversized radii (`20px+`) and pill buttons everywhere
- Tracked-out ALL-CAPS eyebrow labels above every heading
- Numbered `01 / 02 / 03` markers on items that are not actually a sequence
- Single-word italic/colored accent gimmick in every headline
- Emoji used as UI icons, or the sparkles icon (`✨`) for AI actions (name the action plainly: "Summarize", "Shorten")
- Fake pulsing "live" status dots when nothing is actually streaming
- Status badges on every normal row — **badges are for exceptions** (`Delayed`, `Overdue`), not routine `Delivered` / `On time` rows; use color only for meaning
- Too many font sizes (stick to a tight 2–3 size hierarchy per card/screen) or mixed date/number formats (`Jan 4, 2027` next to `01/05/27`, `$1,250.00` next to `980 USD`)
- `→` appended mechanically to every button/link label
- Middle-dot (`A · B · C`), pipe (`|`), or em-dash (`WORD — fragment`) metadata spam
- Dramatic `24px+` drop shadows or gradient borders
- Status dots built with CSS `::before` hacks instead of semantic indicators
- Fading/staggering every section in on page load, or firing toasts for obvious visual state changes (like toggling a switch)

## 4. Safe defaults for operational interfaces

When building an internal tool or dashboard with no existing design system:

- **Layout:** prefer a flat hairline-pane shell (`1px` dividers between top bar, sidebar, KPI strip, main column, and right rail; `20–24px` pane padding) over a grid of floating shadow cards.
- **Top bar & sidebar:** `48–52px` top bar; `240–260px` fixed sidebar, solid background, `1px` right border (no floating shells), `28–32px` nav items.
- **Cards (when needed):** `8–12px` max radius, subtle `1px` border, shadow max `0 2px 8px rgba(0,0,0,0.08)`.
- **Buttons & controls (desktop):** `28–32px` primary buttons, `24px` inline secondary and segmented controls, `20px` status badges; solid fill or simple border, `6–8px` radius, no gradients, no hover bounce. (Keep `>= 44×44px` touch targets on `< 640px` mobile.)
- **Icons:** `16–20px`, single color, no decorative colored circle/square pills behind every icon.
- **Tables:** `40px` row height for dense lists, aligned headers, `tabular-nums`, sticky header for long lists, clear row hover and selection state.

## 5. Pre-ship critique rule

Before shipping, inspect the rendered UI at mobile (`375px`) and desktop (`1280px+`). Ask: *what single redundant label, border, card, or animation can be deleted without losing clarity?* Delete it. A clean audit ("this is sound, no changes needed") is always a valid outcome.
