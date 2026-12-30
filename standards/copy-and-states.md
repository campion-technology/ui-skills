# Interface Copy & States Standard

Words are interface material, not filler. Write from the user's task, never from internal implementation details.

## 1. Plain, active language

- **Name things by user intent, not architecture:** "Notifications", not "Webhook dispatch config".
- **Use specific, active verbs on buttons:** "Save changes", "Publish edition", "Remove member" — never generic "Submit" or "OK".
- **Keep vocabulary consistent across the whole flow:** a button labeled **Publish** produces a status/toast that says **Published** (not "Deployment complete").
- **Sentence case** everywhere for headings, buttons, tabs, and labels. Reserve all-caps only when a specific typographic design system calls for small-caps editorial headers.

## 2. Cut copy slop

- No decorative subtitles that restate the heading ("Manage your team" under "Team").
- No aspirational filler inside apps ("Unlock seamless productivity").
- No middle-dot metadata dumps (`Active · 12 items · Updated 2m ago`) or spaced em-dash label formulas (`STATUS — Ready`) where clean spacing or table columns communicate faster.
- No redundant totals (`All 8` right next to an 8-row list); keep counts when they explain a filter (`2 of 8`).

## 3. Errors & empty states

- **Errors state what failed and how to recover** — never apologize ("Oops! Something went wrong, sorry!"). Example: *"Could not save changes — the server didn't respond. Your edits are still here; try saving again."*
- **Empty states are invitations to act:** one short sentence explaining what belongs here + the direct primary action to create or import the first item.
- **Loading states match final geometry:** use quiet skeletons or inline button progress that preserve layout height instead of jumping the page.

## 4. Required state checklist

Before marking any screen done, verify every applicable state:
- Default / populated
- Empty (first run vs. zero search/filter matches — these need different copy!)
- Loading (initial load vs. refreshing/saving)
- Error (validation error vs. network/permission failure)
- Disabled / read-only (explain *why* when non-obvious)
- Narrow viewport (`375px`) and long strings (truncation or wrapping without breaking layout)
