#!/usr/bin/env bash
# Install the Dalgo marketing skills.
#
#   ./install.sh          copy skills into ~/.claude/skills (Claude Code)
#   ./install.sh --link   symlink instead, so edits in this folder go live (for maintainers)
#   ./install.sh --zip    build one .zip per skill in dist/ (upload to claude.ai → Settings → Capabilities → Skills)
#
# Existing skills with the same name are moved to ~/.claude/skills-backup-<timestamp>/ first.

set -euo pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC="$HERE/skills"
DEST="${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}"
MODE="${1:-copy}"

skills=()
for d in "$SRC"/*/; do skills+=("$(basename "$d")"); done

if [ "$MODE" = "--zip" ]; then
  mkdir -p "$HERE/dist"
  for s in "${skills[@]}"; do
    rm -f "$HERE/dist/$s.zip"
    (cd "$SRC" && zip -qr "$HERE/dist/$s.zip" "$s" -x '*.DS_Store' '*/node_modules/*')
    echo "built dist/$s.zip"
  done
  exit 0
fi

mkdir -p "$DEST"
backup="$HOME/.claude/skills-backup-$(date +%Y%m%d-%H%M%S)"

for s in "${skills[@]}"; do
  if [ -e "$DEST/$s" ] || [ -L "$DEST/$s" ]; then
    mkdir -p "$backup"
    mv "$DEST/$s" "$backup/$s"
    echo "backed up existing $s → $backup/$s"
  fi
  if [ "$MODE" = "--link" ]; then
    ln -s "$SRC/$s" "$DEST/$s"
    echo "linked    $s"
  else
    cp -R "$SRC/$s" "$DEST/$s"
    echo "installed $s"
  fi
done

echo
echo "Done. ${#skills[@]} skills in $DEST."
echo "Optional: copy CLAUDE.md into any project folder where you write about Dalgo."
