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
- **Abstract or fake demo visuals** (floating blurred cards, meaningless charts) → show real product state or live interactive output.
- **Missing real states** → verify empty, loading, error, filtered (`2 of 8`), disabled, and permission-denied states exist.
- **Wrong starting point** → operational dashboards should open *inside the task*, not behind a marketing hero.

### Layer 2 — Structural (Composition & hierarchy)
- **Default 3-box feature grid / bento grid / KPI row** used regardless of content → match layout to the actual comparison or workflow.
- **Card-wrapping everything** → not every list or key-value block belongs inside a bordered rounded card; use spacing and alignment first.
- **Buried primary action** → keep the deciding action visible next to the data it acts on.
- **Mixed alignment** → don't mix centered headers with left-aligned body blocks arbitrarily.
- **Duplicate chrome** → remove redundant subtitles, wrapper boxes, or repeated counts (`All 8` next to an 8-item list).

### Layer 1 — Visual (Surface tells)
Avoid these defaults *unless explicitly requested by the brief*:
- Default purple/indigo gradient washes or neon glows on dark cards
- Floating glassmorphism panels in operational apps
- Oversized radii (`20px+`) and pill buttons everywhere
- Tracked-out ALL-CAPS eyebrow labels above every heading
- Numbered `01 / 02 / 03` markers on items that are not actually a sequence
- Single-word italic/colored accent gimmick in every headline
- `→` appended mechanically to every button/link label
- Middle-dot (`A · B · C`) or em-dash (`WORD — fragment`) metadata spam
- Dramatic `24px+` drop shadows or gradient borders
- Status dots built with CSS `::before` hacks instead of semantic indicators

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
