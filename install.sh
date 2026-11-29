#!/usr/bin/env bash
# Bootstrap the OpenCode system config on Linux/macOS.
# Symlinks the portable files from this repo into ~/.config/opencode so edits
# flow both ways: change in repo -> live config, change in config -> repo.
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/opencode"
BACKUP_DIR="$CONFIG_DIR/backup-$(date +%Y%m%d-%H%M%S)"

mkdir -p "$CONFIG_DIR"

link_one() {
  local name="$1"
  local src="$REPO_DIR/$name"
  local dst="$CONFIG_DIR/$name"

  if [ -L "$dst" ]; then
    echo "skip (already linked): $name"
    return
  fi
  if [ -e "$dst" ]; then
    mkdir -p "$BACKUP_DIR"
    mv "$dst" "$BACKUP_DIR/$name"
    echo "backed up existing: $name -> $BACKUP_DIR/$name"
  fi
  ln -s "$src" "$dst"
  echo "linked: $name"
}

link_one AGENTS.md
link_one ARCHITECT_PROMPT.md
link_one agents

echo
echo "Done. Verify with:"
echo "  ls -la $CONFIG_DIR"
echo "Rules sync: edit here, then git add -A && git commit && git push;"
echo "other machines: git pull."
