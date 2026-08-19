#!/usr/bin/env bash
set -euo pipefail

# AI Toolkit Installer
# Symlinks platform-specific configs to their expected locations

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "🤖 AI Toolkit Installer"
echo "   Repo: $REPO_DIR"
echo ""

# --- Claude Code ---
install_claude() {
  local src="$REPO_DIR/claude"
  local target="$HOME/.claude"

  if [ ! -d "$src" ]; then
    echo "⏭  Claude directory not found, skipping."
    return
  fi

  # Symlink commands directory
  if [ -d "$src/commands" ]; then
    if [ -L "$target/commands" ]; then
      echo "✅ Claude commands symlink already exists."
    elif [ -d "$target/commands" ]; then
      echo "⚠️  $target/commands already exists as a directory."
      echo "   Backing up to $target/commands.bak ..."
      mv "$target/commands" "$target/commands.bak"
      ln -s "$src/commands" "$target/commands"
      echo "✅ Claude commands symlinked."
    else
      ln -s "$src/commands" "$target/commands"
      echo "✅ Claude commands symlinked."
    fi
  fi

  # Symlink skills directory (when ready)
  if [ -d "$src/skills" ] && [ "$(ls -A "$src/skills" 2>/dev/null)" ]; then
    echo "ℹ️  Claude skills: add to $target/skills/ when needed."
  fi
}

# --- Run ---
install_claude

echo ""
echo "🎉 Done! Restart your AI agent to pick up changes."
