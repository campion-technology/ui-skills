# 17 Micro-Interaction & UI Craft Details

High-leverage details AI tools routinely omit by default, with concrete implementation patterns. Reusable CSS utilities for the stylesheet-driven items live in [`css/micro-interactions.css`](../css/micro-interactions.css).

## Tactile & Feedback

### 1. Button press feedback
Slightly compress buttons on `:active` (`transform: scale(0.97)` over `100–150ms`) so clicks feel physical without moving neighboring layout.

### 2. Inline status inside the button
Show `"Saving…"` → `"Saved"` directly inside the triggering button (keeping `min-width` fixed so the button never jumps sideways) instead of flashing a disconnected toast for routine saves.

### 3. Undo instead of "Are you sure?"
For reversible actions (archive, delete draft, remove item), act immediately and present an inline or toast **Undo** action for `5–8s`. Reserve confirmation dialogs for truly irreversible or destructive operations (billing, permanent purge, permissions).

### 4. Patient (on-blur) validation
Never scream an error while the user is still typing their first attempt. Validate **on blur** (when leaving the field) or **on submit**; once an error is shown, clear it eagerly **on input** the moment the value becomes valid.

## Motion & Spatial Feel

### 5. Magnetic snap
When dragging panels, sliders, crop handles, or list items near a natural resting point (edges, grid lines, default detent), snap cleanly within a small threshold (`6–12px`) with light visual feedback.

### 6. Start fast, end slow
Use strong `ease-out` (`cubic-bezier(0.23, 1, 0.32, 1)`) for entrances and responses. Fast initial velocity registers immediate responsiveness even at identical durations.

### 7. Directional transitions (forward / back)
Going deeper into a flow (step 1 → step 2, list → detail) slides content **left** (`translateX(16px) → 0`); going back slides **right** (`translateX(-16px) → 0`). Respect `prefers-reduced-motion`.

### 8. Cursor discoverability (canvas / full-screen tools)
In dense spatial canvases or presentation/reader tools where the pointer can get lost, keep cursor affordances distinct (`grab` / `grabbing`, `zoom-in`, clear hover targets) and avoid hiding the native cursor unexpectedly.

### 9. Magic corners & Fitts's Law
Place high-frequency corner actions (close, sidebar toggle, primary toolbar edge) flush against the viewport or container edge (or extend their hit area to the edge with padding) so the screen boundary catches the cursor.

## Visual & Typographic Polish

### 10. Blurry-to-sharp media loading
Render a tiny low-res placeholder (or dominant-color frame with `filter: blur(12px); transform: scale(1.04)`) and transition smoothly to `filter: blur(0); transform: scale(1)` on `onload`, preventing jarring image pop-in and CLS.

### 11. Optical alignment
Geometric centering often looks wrong for asymmetric glyphs (play triangles `▶`, arrows, send icons, circular avatars next to uppercase text). Nudge visually (`translateX(1px)` on a play icon) until it *looks* centered.

### 12. Balanced headlines
Apply `text-wrap: balance` to headings (`h1–h3`, dialog titles, callouts) and `text-wrap: pretty` to body paragraphs so short final lines never strand a single orphan word.

### 13. Soft shadows over harsh borders
On light surfaces, pair an ultra-subtle hairline (`0 0 0 1px rgba(0,0,0,0.06)`) with a soft multi-stop shadow (`0 1px 2px rgba(0,0,0,0.04), 0 6px 16px rgba(0,0,0,0.06)`) instead of heavy solid gray borders.

### 14. Scroll-edge fade
Apply a subtle `mask-image` fade at the overflowing edge(s) of horizontal tab bars, carousels, or scrollable sidebars so users immediately see that more content exists off-screen without ugly scrollbars.

### 15. Proximity grouping
Use tight spacing (`4–8px`) between a label and its value/control, and generous spacing (`20–32px`) between unrelated groups. Readers parse relationships instantly without extra divider lines.

## Data Entry Ergonomics

### 16. Group long numbers
Format 16-digit card numbers, verification codes, IBANs, and phone numbers in readable chunks (`4242 4242 4242 4242`, `842 910`) using `font-variant-numeric: tabular-nums`.

### 17. Accept any reasonable input format
Never reject a phone number, credit card, postal code, or URL because the user typed spaces, dashes, parentheses, or leading/trailing whitespace. Accept freely, normalize silently on blur/submit, and format cleanly.
