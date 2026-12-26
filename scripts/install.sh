#!/usr/bin/env bash
set -euo pipefail

TARGET="all"
MODE="copy"

while [[ $# -gt 0 ]]; do
  case "$1" in
    --target)
      TARGET="$2"
      shift 2
      ;;
    --mode)
      MODE="$2"
      shift 2
      ;;
    *)
      echo "Unknown argument: $1" >&2
      echo "Usage: $0 [--target all|cursor|claude] [--mode copy|link]" >&2
      exit 1
      ;;
  esac
done

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
SKILLS_SRC="$REPO_ROOT/skills"

install_item() {
  local src="$1"
  local dest="$2"

  rm -rf "$dest"
  if [[ "$MODE" == "link" ]]; then
    ln -s "$src" "$dest"
    echo "[LINK] $dest -> $src"
  else
    cp -R "$src" "$dest"
    echo "[COPY] $src -> $dest"
  fi
}

sync_target() {
  local name="$1"
  local skills_dest="$2"

  echo ""
  echo "=== Syncing to $name ($MODE) ==="
  mkdir -p "$skills_dest"

  for dir in "$SKILLS_SRC"/*/; do
    [[ -d "$dir" ]] || continue
    if [[ -f "${dir}SKILL.md" ]]; then
      local skill_name
      skill_name="$(basename "$dir")"
      install_item "${dir%/}" "$skills_dest/$skill_name"
    fi
  done
}

if [[ "$TARGET" == "all" || "$TARGET" == "cursor" ]]; then
  sync_target "Cursor" "$HOME/.cursor/skills"
fi

if [[ "$TARGET" == "all" || "$TARGET" == "claude" ]]; then
  sync_target "Claude Code" "$HOME/.claude/skills"
fi

echo ""
echo "Done."
