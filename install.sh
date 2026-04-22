#!/usr/bin/env bash
# install.sh — wire Bulwark agents into ~/.claude/agents/ for global availability
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
AGENTS_SRC="$REPO_DIR/.claude/agents"
AGENTS_DEST="$HOME/.claude/agents"

echo "Installing Bulwark agents to $AGENTS_DEST ..."

mkdir -p "$AGENTS_DEST"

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
ls "$AGENTS_DEST"/*.md | xargs -I{} basename {} .md | sed 's/^/  - /'
