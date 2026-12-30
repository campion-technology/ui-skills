#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
SKILLS_DIR="$SCRIPT_DIR/skills"

FORCE=0
DRY_RUN=0
UNINSTALL=0
TARGETS=()

usage() {
  cat <<'EOF'
Usage: ./install.sh [options]

Symlink every skill in ./skills into your local coding-agent skill directories
(by default ~/.claude/skills and ~/.agents/skills) without touching unrelated
entries.

Options:
  --target <dir>   Target skills directory (repeatable; overrides defaults)
  --force          Replace existing non-symlink directories that differ
  --dry-run        Print planned actions without changing files
  --uninstall      Remove symlinks pointing into this repository
  -h, --help       Show this help
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --target)
      [[ $# -ge 2 ]] || { echo "error: --target requires a directory" >&2; exit 2; }
      TARGETS+=("$2")
      shift 2
      ;;
    --force)
      FORCE=1
      shift
      ;;
    --dry-run)
      DRY_RUN=1
      shift
      ;;
    --uninstall)
      UNINSTALL=1
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "error: unknown option: $1" >&2
      usage >&2
      exit 2
      ;;
  esac
done

if [[ ${#TARGETS[@]} -eq 0 ]]; then
  TARGETS=(
    "${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}"
    "${AGENTS_SKILLS_DIR:-$HOME/.agents/skills}"
  )
fi

run() {
  if [[ $DRY_RUN -eq 1 ]]; then
    printf '[dry-run]'
    printf ' %q' "$@"
    printf '\n'
  else
    "$@"
  fi
}

install_target() {
  local target_dir="$1"
  echo "==> $target_dir"

  if [[ $UNINSTALL -eq 0 ]]; then
    run mkdir -p "$target_dir"
  elif [[ ! -d "$target_dir" ]]; then
    return 0
  fi

  # Prune stale symlinks (or all symlinks on --uninstall) pointing into this repo.
  if [[ -d "$target_dir" ]]; then
    local entry link_target
    for entry in "$target_dir"/*; do
      [[ -L "$entry" ]] || continue
      link_target="$(readlink "$entry")"
      case "$link_target" in
        "$SKILLS_DIR"/*)
          if [[ $UNINSTALL -eq 1 || ! -d "$link_target" ]]; then
            echo "  remove $entry -> $link_target"
            run rm "$entry"
          fi
          ;;
      esac
    done
  fi

  if [[ $UNINSTALL -eq 1 ]]; then
    return 0
  fi

  local src name dest existing_target
  local skipped=0
  for src in "$SKILLS_DIR"/*; do
    [[ -d "$src" && -f "$src/SKILL.md" ]] || continue
    name="$(basename "$src")"
    dest="$target_dir/$name"

    if [[ -L "$dest" ]]; then
      existing_target="$(readlink "$dest")"
      if [[ "$existing_target" == "$src" ]]; then
        continue
      fi
      echo "  relink $dest -> $src"
      run rm "$dest"
      run ln -s "$src" "$dest"
    elif [[ -e "$dest" ]]; then
      if [[ -d "$dest" ]] && diff -rq "$dest" "$src" >/dev/null 2>&1; then
        echo "  convert $dest -> $src (identical copy)"
        run rm -rf "$dest"
        run ln -s "$src" "$dest"
      elif [[ $FORCE -eq 1 ]]; then
        echo "  replace $dest -> $src (--force)"
        run rm -rf "$dest"
        run ln -s "$src" "$dest"
      else
        echo "  skip $dest (non-symlink differs; re-run with --force to replace)" >&2
        skipped=1
      fi
    else
      echo "  link $dest -> $src"
      run ln -s "$src" "$dest"
    fi
  done

  return $skipped
}

rc=0
for t in "${TARGETS[@]}"; do
  install_target "$t" || rc=1
done

exit $rc
