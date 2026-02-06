#!/bin/bash

# Claude Code Settings Installer for Mac
# Usage: ./install.sh

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CLAUDE_DIR="$HOME/.claude"

echo "=== Claude Code Settings Installer ==="
echo ""

# Check if .claude directory exists
if [ -d "$CLAUDE_DIR" ]; then
    echo "Existing .claude directory found."
    read -p "Do you want to backup existing settings? (y/n): " backup_choice
    if [ "$backup_choice" = "y" ] || [ "$backup_choice" = "Y" ]; then
        BACKUP_DIR="$HOME/.claude-backup-$(date +%Y%m%d-%H%M%S)"
        echo "Backing up to $BACKUP_DIR..."
        cp -r "$CLAUDE_DIR" "$BACKUP_DIR"
        echo "Backup completed."
    fi
fi

# Create .claude directory if it doesn't exist
mkdir -p "$CLAUDE_DIR"

# Copy CLAUDE.md
if [ -f "$SCRIPT_DIR/CLAUDE.md" ]; then
    cp "$SCRIPT_DIR/CLAUDE.md" "$CLAUDE_DIR/"
    echo "[OK] CLAUDE.md installed"
fi

# Copy settings.json
if [ -f "$SCRIPT_DIR/settings.json" ]; then
    cp "$SCRIPT_DIR/settings.json" "$CLAUDE_DIR/"
    echo "[OK] settings.json installed"
fi

# Copy rules
if [ -d "$SCRIPT_DIR/rules" ]; then
    mkdir -p "$CLAUDE_DIR/rules"
    cp -r "$SCRIPT_DIR/rules/"* "$CLAUDE_DIR/rules/"
    echo "[OK] rules/ installed"
fi

# Copy agents
if [ -d "$SCRIPT_DIR/agents" ]; then
    mkdir -p "$CLAUDE_DIR/agents"
    cp -r "$SCRIPT_DIR/agents/"* "$CLAUDE_DIR/agents/"
    echo "[OK] agents/ installed"
fi

# Copy commands
if [ -d "$SCRIPT_DIR/commands" ]; then
    mkdir -p "$CLAUDE_DIR/commands"
    cp -r "$SCRIPT_DIR/commands/"* "$CLAUDE_DIR/commands/"
    echo "[OK] commands/ installed"
fi

# Copy skills
if [ -d "$SCRIPT_DIR/skills" ]; then
    mkdir -p "$CLAUDE_DIR/skills"
    cp -r "$SCRIPT_DIR/skills/"* "$CLAUDE_DIR/skills/"
    echo "[OK] skills/ installed"
fi

echo ""
echo "=== Installation Complete ==="
echo ""
echo "Settings installed to: $CLAUDE_DIR"
echo ""
echo "Restart Claude Code for changes to take effect."
