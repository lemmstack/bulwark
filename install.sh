#!/usr/bin/env bash
# install.sh — wire Bulwark agents into ~/.claude/agents/ for global availability
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
AGENTS_SRC="$REPO_DIR/.claude/agents"
AGENTS_DEST="$HOME/.claude/agents"

echo "Installing Bulwark agents to $AGENTS_DEST ..."

[ -d "$AGENTS_SRC" ] || { echo "ERROR: $AGENTS_SRC not found"; exit 1; }

mkdir -p "$AGENTS_DEST"

shopt -s nullglob
for src in "$AGENTS_SRC"/*.md; do
  name="$(basename "$src")"
  dest="$AGENTS_DEST/$name"
  if [ -L "$dest" ] && [ "$(readlink "$dest")" = "$src" ]; then
    echo "  already linked: $name"
  else
    ln -sf "$src" "$dest"
    echo "  linked: $name"
  fi
done

echo ""
echo "Done. Restart Claude Code for changes to take effect."
echo "Agents available in all Claude Code sessions:"
for f in "$AGENTS_DEST"/*.md; do
  [ -e "$f" ] && echo "  - $(basename "$f" .md)"
done
