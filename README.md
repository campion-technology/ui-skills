# UI Skills

Coding-agent skills, craft standards, and drop-in CSS primitives for building intentional, high-craft UI without generic AI slop. Each skill is a plain `SKILL.md` folder that works with Claude Code, Codex, Antigravity, and other `SKILL.md`-compatible agents.

## Install

### Option 1: Skills CLI (fastest)

```bash
npx skills add campion-technology/ui-skills
```

### Option 2: Clone and symlink

```bash
git clone https://github.com/campion-technology/ui-skills.git ~/src/ui-skills
~/src/ui-skills/install.sh
```

`install.sh` symlinks every skill in `skills/` into `~/.claude/skills` and `~/.agents/skills` without touching unrelated skills. Useful flags:

- `--target <dir>` — install only into specific directory/directories (repeatable)
- `--force` — replace existing non-symlink skill directories that differ
- `--dry-run` — preview changes without modifying anything
- `--uninstall` — remove symlinks pointing into this repository

Update later with `git -C ~/src/ui-skills pull`.

## Skills

- [`ui-craft`](skills/ui-craft/SKILL.md) — Build intentional, high-craft UI (surface mode, token spec, motion gate, micro-interactions, and pre-ship checks)
- [`ui-review`](skills/ui-review/SKILL.md) — Read-only UI critique and anti-slop audit ranked from deepest broken layer upward (Brand → Conceptual → Structural → Visual → Motion/Accessibility)
- [`better-microcopy`](skills/better-microcopy/SKILL.md) — Write, implement, or review product UI copy (controls, dialogs, errors, empty states, permissions, and feedback)
- [`design-system-architecture`](skills/design-system-architecture/SKILL.md) — Structure or audit a UI codebase for coding-agent reliability (router `AGENTS.md`, lint-enforced boundaries/tokens, colocated typed docs, and vertical UI layering)
- [`perceived-performance`](skills/perceived-performance/SKILL.md) — Make interfaces feel instant with 20 perceived-performance patterns (optimistic UI, prefetching, stale-while-revalidate, streaming, skeletons, virtualization, background tasks, and zero-CLS)

## Reference Standards & Drop-in CSS

Optional deeper documentation and reusable CSS utilities backing the skills:

| Path | What it provides |
|---|---|
| [`standards/design-systems.md`](standards/design-systems.md) | Unified baseline synthesized from Apple HIG, Fluent 2, Ant Design, Material 3, Atlassian, and IBM Carbon |
| [`standards/anti-slop.md`](standards/anti-slop.md) | 3-layer AI-slop taxonomy (Conceptual → Structural → Visual), surface modes, and operational UI defaults |
| [`standards/motion.md`](standards/motion.md) | Motion engineering gate (frequency, purpose, GPU-only properties, curves, durations, springs, reduced motion) |
| [`standards/micro-interactions.md`](standards/micro-interactions.md) | 17 high-leverage UI details AI skips by default, with concrete implementation patterns |
| [`standards/perceived-performance.md`](standards/perceived-performance.md) | 20 perceived-performance patterns ("instant feel") with latency thresholds, safety guardrails, and tests |
| [`standards/copy-and-states.md`](standards/copy-and-states.md) | Interface copywriting, empty states, error handling, and action naming |
| [`css/tokens.css`](css/tokens.css) | 4/8px spacing scale, radii, soft elevation, focus ring, dark mode, and motion curves |
| [`css/micro-interactions.css`](css/micro-interactions.css) | CSS utilities for press feedback, balanced headlines, scroll fades, blur-up images, and hover-gated motion |
| [`css/gradients.css`](css/gradients.css) | 20 curated 5-stop color gradients (`.grad-*` and `--grad-*`) |

## License

MIT
