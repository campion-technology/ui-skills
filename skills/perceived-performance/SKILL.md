---
name: perceived-performance
description: >-
  Make web and app interfaces feel instant using 20 perceived-performance patterns (optimistic UI, prefetching, stale-while-revalidate, streaming, skeletons, virtualization, background tasks, and zero-CLS). Use when building, auditing, or speeding up user-facing flows.
---

# Perceived Performance

Make interfaces feel instant by eliminating blank screens, layout jumps, and unnecessary waits. Full reference table, guardrails, and test checks live in `standards/perceived-performance.md` in this repository. Pick only the patterns that fit the surface and risk profile—never trade correctness or safety for speed.

## 1. Immediate feedback (< 100ms)

1. **Pressed state:** give every interactive control visual feedback within `100ms`. Disable duplicate submits while in flight, show inline progress if the action takes `> 1s`, and re-enable cleanly on error.
2. **Optimistic UI:** update the screen first, persist in the background, and roll back only that change with a short error if saving fails. **Never** use for payments, bookings, or irreversible actions.
3. **Undo toast over confirm dialogs:** execute reversible delete/archive actions immediately and offer `Undo` for `~5s` (soft-delete first, purge later). Keep confirmation dialogs only for truly irreversible actions.
4. **Command palette (`Cmd+K` / `Ctrl+K`):** for operational/power-user apps, expose pages and permitted actions in a keyboard palette that filters in `< 100ms`, displays shortcuts beside actions, and still confirms irreversible commands.

## 2. Start work before the click

5. **Upload on select:** begin slow uploads or file processing as soon as the user picks a file while they finish the form. Keep uploads private until saved and delete orphaned files if cancelled.
6. **Prefetch on hover / touchstart:** preload a safe `GET` route after `~100ms` of pointer hover or on `touchstart` (one target at a time, short TTL). **Never** prefetch state-changing links (log out, delete, purchase).
7. **Prefetch next items:** in feeds, carousels, or readers, stay 2–3 items ahead (drop to 1 on slow connections) and evict items more than ~5 behind to bound memory.
8. **Debounced live search:** run search `~150ms` after typing pauses without requiring Enter. Keep previous results visible until new ones arrive, and abort or ignore stale out-of-order responses.

## 3. Zero blank screens & zero layout shift

9. **Stale-while-revalidate:** cache the last screen per user (excluding passwords, tokens, and live prices/payments), render it immediately on open, refresh quietly without shifting scroll position, and wipe on logout.
10. **Pending navigation:** for `~1s` route loads, keep the current page visible and interactive until the next is ready; show a thin top progress bar after `300ms`, swap atomically (zero white flash), and report load failure cleanly.
11. **Overlap transition with loading:** start fetching on tap while running a `200–300ms` transition. Never artificially delay an already-ready screen, and honor `prefers-reduced-motion`.
12. **Skeleton screens:** replace full-page spinners with a skeleton matching the real layout box-for-box; hydrate each section as its data arrives.
13. **Blur-up placeholders:** inline tiny blurred previews (e.g., BlurHash / tiny data URI) for above-the-fold images and crossfade the full image over `~200ms`.
14. **Prevent layout shift (CLS):** reserve explicit `width`/`height` or `aspect-ratio` for every image, video, banner, and async slot on mobile and desktop. Target `CLS < 0.1`—never let late content push buttons out from under a cursor or thumb.

## 4. Scale rendering & initial load

15. **List virtualization:** window lists that can exceed `~100` rows (render visible rows plus a small overscan buffer), preserve scroll position on back navigation, and keep app-level search covering all rows.
16. **Lazy load below the fold:** load above-the-fold content and primary controls first; defer comments, charts, footers, closed tabs, and collapsed menus until scrolled near or opened.

## 5. Honest progress for long waits

17. **Stream responses:** stream long or AI-generated output so first words appear within `1–2s`, keep auto-scroll gentle (yield if the user scrolls up), and wire the Stop button to abort server-side work too.
18. **Real step-by-step progress (`> 3s`):** replace generic spinners with real backend steps ticked off as they complete, showing early partial results as soon as available. **Never** invent fake progress steps.
19. **Time remaining (`> 10s`):** show count/percentage and a conservative rounded-up ETA derived from real progress (early feels great; slipping backward feels broken). Fall back to the current step if ETA cannot be estimated honestly.
20. **Background task panel:** run long uploads/exports in a corner tray that survives route changes, shows status and a link to the result, offers retry on failure, and warns before closing the tab while active.

## 6. Verification

Test critical flows on a throttled network (Slow 3G) and verify:
- Zero white flashes across 5 consecutive page navigations.
- Zero layout shift (`CLS < 0.1`) during initial load and async hydration.
- Optimistic updates, live search, and background tasks recover cleanly when the network fails or responds out of order.
