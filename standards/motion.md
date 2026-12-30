# Motion Engineering Standard

Distilled from Emil Kowalski's animation engineering philosophy and platform HIG guidelines. Two failure modes exist — **animating something that shouldn't animate** is worse than animating poorly.

## 1. Frequency gate (should this animate at all?)

Run this gate first. Producing zero lines of animation code is often the right call.

| Usage frequency | Examples | Rule |
|---|---|---|
| **100+ times/day** | Keyboard shortcuts, command palette toggle, tab switching | **No animation. Ever.** Instant state change. |
| **Tens of times/day** | Hover states, list selection, button press | Fast & near-imperceptible (`100–160ms`), or none |
| **Occasional** | Modals, drawers, popovers, toasts, accordions | Standard crisp animation (`150–300ms`) |
| **Rare / first-time** | Onboarding, major milestone/success | Delight budget lives here |

## 2. Purpose check

Before writing a transition, name its job in one phrase:
- **Feedback** — confirm the interface heard the action (button press)
- **Spatial consistency** — show where an element came from or went (drawer, directional slide)
- **State indication** — make a change legible (saving → saved, toggle)
- **Preventing jarring teleports** — smooth layout/content transitions
- **Explanation / delight** — rare or onboarding moments only

If you cannot name the purpose, do not animate it. Never animate data the user is actively reading or acting on.

## 3. Cheapest tool that works

1. **CSS `transition`** — hover, press, color, attribute/class toggles (default choice).
2. **CSS `@starting-style`** — entry animation on mount with zero JS state.
3. **CSS `@keyframes`** — predetermined non-interruptible animations on compositor properties.
4. **Web Animations API (`element.animate`)** — programmatic control without adding a library.
5. **Motion (`motion.dev`)** — only when you truly need interruptible springs, shared layout animations, or gesture physics.

## 4. Properties (GPU compositor only)

- Animate **`transform`** and **`opacity`** (plus `clip-path` when appropriate). They run on the GPU compositor without triggering layout or paint.
- **Never** animate `width`, `height`, `margin`, `padding`, `top`, `left`, or use `transition: all`. (Exception: accordions where `grid-template-rows: 0fr → 1fr` or measured height is unavoidable.)
- **Never enter from `scale(0)`.** Start from `scale(0.94–0.97)` + `opacity: 0`. Nothing real pops into existence from zero size.
- **Anchor `transform-origin` to the trigger** for popovers, dropdowns, menus, and tooltips. (Modals are centered and exempt.)
- Use percentages inside `translate()` (`translateY(100%)`) so motion scales with element size.

## 5. Easing & duration

**Never use `ease-in` for UI entrances or interactions.** It starts slow right when the user is watching. Start fast, end slow (`ease-out`) so the interface feels snappy in the exact same milliseconds.

```css
:root {
  --ease-out: cubic-bezier(0.23, 1, 0.32, 1);      /* default UI enter/exit */
  --ease-in-out: cubic-bezier(0.77, 0, 0.175, 1);  /* on-screen repositioning */
  --ease-drawer: cubic-bezier(0.32, 0.72, 0, 1);   /* sheets & drawers */
}
```

| Element | Duration | Easing |
|---|---|---|
| Button press (`:active`) | `100–160ms` | `--ease-out` |
| Hover / color shift | `120–180ms` | `ease` |
| Tooltips & small popovers | `125–200ms` | `--ease-out` |
| Dropdowns & selects | `150–250ms` | `--ease-out` |
| Modals, drawers, toasts | `200–350ms` | `--ease-drawer` / `--ease-out` |
| Stagger between list items | `30–60ms` | Cap total stagger `< 250ms` |

Keep everyday UI animations **under `300ms`**. For gesture-driven springs: `{ type: "spring", duration: 0.45, bounce: 0.15 }` (keep bounce `<= 0.25`; zero bounce in operational apps).

## 6. Interruption & exit

- Use **CSS transitions** (never keyframes) for anything a user can trigger rapidly (toggles, toasts, tabs): transitions smoothly retarget from the current value instead of jumping back to 0%.
- **Exit the way it entered.** A toast entering from the bottom exits downward; going forward slides left, going back slides right.

## 7. Mandatory guards (ship every time)

1. **Reduced motion** — replace movement with a gentle opacity fade (or instant swap), never leave big transforms running:
   ```css
   @media (prefers-reduced-motion: reduce) {
     *, *::before, *::after {
       scroll-behavior: auto !important;
     }
   }
   ```
2. **Hover gating** — prevent sticky hover transforms on touch devices:
   ```css
   @media (hover: hover) and (pointer: fine) {
     .interactive:hover { /* hover-only feedback */ }
   }
   ```

## Never-ship checklist

- No `transition: all`
- No `scale(0)` entrances
- No `ease-in` on UI interactions
- No animation on keyboard shortcuts or 100+/day actions
- No UI duration `> 300ms` without a documented modal/drawer reason
- No unguarded `:hover` transforms on touchscreens
- No shipping without `prefers-reduced-motion`
