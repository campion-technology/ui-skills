# Perceived Performance Standards

Twenty concrete patterns that make web and native apps feel instant, organized by latency budget. Raw server speed matters, but perceived speed—eliminating blank screens, layout jumps, and silent waits—often delivers a larger UX jump.

## Quick reference

| # | Pattern | Threshold / trigger | Common mistake to avoid | Verification test |
|---|---|---|---|---|
| 1 | **Optimistic UI** | Reversible mutations (like, rename, message) | Using it on payments, bookings, or one-way actions | Tap on Slow 3G — UI updates immediately and rolls back cleanly on forced 500 |
| 2 | **Upload on select** | File picked inside a form | Waiting until "Submit/Share" to begin uploading | Pick a large file, type for 30s, save — completes immediately; cancel deletes orphan |
| 3 | **Undo toast** | Reversible delete / archive | Losing attachments or sub-records on Undo | Delete an item with attachments, click Undo within 5s — everything restores |
| 4 | **Skeleton screen** | Initial/async page or section load | Skeleton boxes that don't match final layout geometry | Open on Slow 3G — layout-matched skeleton appears immediately, no blank spinner |
| 5 | **Stale-while-revalidate** | Returning to main lists/screens | Showing stale live prices or leaking cached data across accounts | Reopen on Slow 3G — last view renders instantly, updates without scroll jump, wipes on logout |
| 6 | **Prefetch on hover / touchstart** | `100ms` hover dwell or `touchstart` | Prefetching every link on the page or prefetching mutating links | Rest on a safe link for 150ms then click — instant navigation |
| 7 | **0.1s pressed state** | Every button / interactive control | Button looks unchanged on tap or allows double-submit | Press and hold — visual change within `100ms`; busy indicator after `1s` |
| 8 | **Stream responses** | Long or AI-generated outputs | 12-second spinner followed by a wall of text | Ask a long query — first tokens within `1–2s`; Stop aborts server-side too |
| 9 | **Real step-by-step progress** | Waits `> 3s` | Fake timed progress steps that run even offline | Kill network mid-run — step ticks stop immediately |
| 10 | **Prefetch next items** | Feeds, carousels, galleries, readers | Loading only when the user hits the bottom; unbounded memory | Stay 5s, advance twice — zero spinner; memory stays bounded |
| 11 | **Blur-up placeholder** | Above-the-fold photos/media | Empty white boxes while images download | Open on Slow 3G — blurred preview arrives with HTML, sharp fades in over `200ms` |
| 12 | **Debounced live search** | Search inputs (`~150ms` pause) | Clearing results on every keystroke; letting stale responses overwrite newer ones | Type 3 letters and pause — results appear without Enter; fast typing never flashes stale results |
| 13 | **Pending navigation** | Route transitions taking `~0.3–1.5s` | White flash between routes | Click through 5 pages — zero white flashes; thin top bar after `300ms` |
| 14 | **List virtualization** | Lists that can exceed `100` rows | Rendering thousands of DOM nodes; breaking scroll restore or search | Seed 5,000 rows — smooth scroll, back navigation restores row, search covers all rows |
| 15 | **Lazy load below the fold** | Offscreen sections, closed tabs/menus | Blocking first paint on chat widgets or below-the-fold charts | Load on Slow 3G — hero/primary controls interactive before offscreen assets |
| 16 | **Time remaining** | Waits `> 10s` | Jumpy ETA that climbs from 2m to 7m | Time a real run — finishes at or before rounded-up ETA |
| 17 | **Background task panel** | Uploads, exports, long jobs | Blocking the whole screen with a modal spinner | Start export, navigate to another page — job continues in corner tray with retry |
| 18 | **Prevent layout shift (CLS)** | All media, ads, banners, async slots | Cookie/status banners pushing primary buttons down | Reload on Slow 3G — `CLS < 0.1`, no control shifts under pointer |
| 19 | **Command palette** | Operational / power-user apps (`Cmd+K` / `Ctrl+K`) | Hidden shortcuts nobody discovers | Complete a full task via keyboard without touching the mouse |
| 20 | **Overlap transition with load** | Screen transitions (`200–300ms`) | Adding artificial delay to an already-ready screen | Tap on slow screen — transition starts immediately, respects `prefers-reduced-motion` |

## Safety & privacy guardrails

- **Never fake honesty:** never invent fake progress steps (#9) or fake optimistic success on irreversible financial/booking mutations (#1).
- **Never prefetch mutations:** hover/touch prefetching (#6) must strictly target idempotent `GET` routes—never logout, delete, approve, or purchase endpoints.
- **Scope and wipe client caches:** stale-while-revalidate caches (#5) must be keyed per authenticated user, exclude credentials/sensitive payment data, and clear completely on logout.
- **Respect user preferences:** honor `prefers-reduced-motion: reduce` (#11, #20), `Save-Data` / slow-connection signals (#7, #10), and `beforeunload` warnings for active background uploads (#17).
