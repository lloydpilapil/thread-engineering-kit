#!/bin/bash
# Thread Engineering Kit - Installer
# Copies thread commands into your project's .claude/commands/ directory.
#
# Usage:
#   ./install.sh                    # installs to current project
#   ./install.sh /path/to/project   # installs to specified project

set -e

TARGET_DIR="${1:-.}"
COMMANDS_DIR="$TARGET_DIR/.claude/commands"

if [ ! -d "$TARGET_DIR" ]; then
  echo "Error: Directory '$TARGET_DIR' does not exist."
  exit 1
fi

mkdir -p "$COMMANDS_DIR"

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SOURCE_DIR="$SCRIPT_DIR/commands"

if [ ! -d "$SOURCE_DIR" ]; then
  echo "Error: Commands directory not found at '$SOURCE_DIR'."
  exit 1
fi

echo "Installing Thread Engineering Kit..."
echo "Target: $COMMANDS_DIR"
echo ""

count=0
for file in "$SOURCE_DIR"/thread-*.md; do
  filename=$(basename "$file")
  cp "$file" "$COMMANDS_DIR/$filename"
  echo "  + $filename"
  count=$((count + 1))
done

echo ""
echo "Done. $count thread commands installed."
echo ""
echo "Usage in Claude Code:"
echo "  /thread-base \"Fix the login bug\""
echo "  /thread-parallel \"Build 3 independent API endpoints\""
echo "  /thread-chain \"Implement auth system (design, build, test)\""
echo "  /thread-review \"Review the last feature\""
echo ""
echo "Full guide: https://github.com/nicholaspilapil/thread-engineering-kit"
