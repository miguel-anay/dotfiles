#!/bin/bash
set -e

DOTFILES="$(cd "$(dirname "$0")" && pwd)"

echo "Installing dotfiles from $DOTFILES..."

# Claude Code commands
mkdir -p ~/.claude/commands
for file in "$DOTFILES/claude/commands/"*.md; do
  [ -f "$file" ] || continue
  ln -sf "$file" ~/.claude/commands/$(basename "$file")
  echo "  linked: ~/.claude/commands/$(basename "$file")"
done

echo "Done."
