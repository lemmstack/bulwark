#!/usr/bin/env bash
# install.sh — wire Bulwark agents into ~/.claude/agents/ for global availability
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
AGENTS_SRC="$REPO_DIR/.claude/agents"
AGENTS_DEST="$HOME/.claude/agents"

DRY_RUN=0

usage() {
  echo "Usage: $(basename "$0") [-n|--dry-run]" >&2
}

for arg in "$@"; do
  case "$arg" in
    -n|--dry-run)
      DRY_RUN=1
      ;;
    *)
      echo "Error: unknown flag '$arg'" >&2
      usage
      exit 1
      ;;
  esac
done

if [ "$DRY_RUN" -eq 1 ]; then
  echo "[dry-run] Would install Bulwark agents to $AGENTS_DEST ..."
  echo "[dry-run] Would run: mkdir -p $AGENTS_DEST"
else
  echo "Installing Bulwark agents to $AGENTS_DEST ..."
  mkdir -p "$AGENTS_DEST"
fi

for src in "$AGENTS_SRC"/*.md; do
  name="$(basename "$src")"
  dest="$AGENTS_DEST/$name"
  if [ "$DRY_RUN" -eq 1 ]; then
    if [ -L "$dest" ] && [ "$(readlink "$dest")" = "$src" ]; then
      echo "[dry-run] would skip (already linked): $name"
    else
      echo "[dry-run] would link: $name -> $src"
    fi
  else
    if [ -L "$dest" ] && [ "$(readlink "$dest")" = "$src" ]; then
      echo "  already linked: $name"
    else
      ln -sf "$src" "$dest"
      echo "  linked: $name"
    fi
  fi
done

if [ "$DRY_RUN" -eq 1 ]; then
  echo ""
  echo "[dry-run] No changes made."
else
  echo ""
  echo "Done. Restart Claude Code for changes to take effect."
  echo "Agents available in all Claude Code sessions:"
  ls "$AGENTS_DEST"/*.md | xargs -I{} basename {} .md | sed 's/^/  - /'
fi
