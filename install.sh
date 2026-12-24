#!/usr/bin/env bash
# Installs /manager: links the skill into place. Safe to run again.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
mkdir -p ~/.claude/skills ~/.local/bin
dest=~/.claude/skills/manager
if [ -e "$dest" ] && [ ! -L "$dest" ]; then mv "$dest" ~/.claude/manager-skill.bak.$(date +%s); fi
ln -sfn "$here/skills/manager" "$dest"
ln -sf "$here/board" ~/.local/bin/board
echo "start-manager installed: /manager, and the board command."
