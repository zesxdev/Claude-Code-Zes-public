#!/bin/bash
# install-claude.sh — one-command Claude Code installer for Termux/Android.
# Pulls the real Claude Code installer + a least-privilege settings template.
#
#   curl -fsSL https://raw.githubusercontent.com/zesxdev/Claude-Code-Zes-public/master/install-claude.sh | bash
#
set -euo pipefail

BASE="https://raw.githubusercontent.com/zesxdev/Claude-Code-Zes-public/master"

echo "==> Step 1/2: Claude Code Termux installer"
curl -fsSL --retry 3 "$BASE/claude-codex.sh" -o /tmp/claude-codex.sh
bash /tmp/claude-codex.sh install claude
rm -f /tmp/claude-codex.sh

echo "==> Step 2/2: least-privilege settings template"
# Create a settings.json ONLY if none exists; never overwrite an existing config.
CLAUDE_DIR="$HOME/.claude"
SETTINGS="$CLAUDE_DIR/settings.json"
TEMPLATE_URL="$BASE/configs/claude-settings.example.json"
if [ -e "$SETTINGS" ]; then
    echo "    $SETTINGS already exists — leaving it untouched. (Template available at $TEMPLATE_URL)"
else
    mkdir -p "$CLAUDE_DIR"
    echo "    Fetching least-privilege template -> $SETTINGS"
    curl -fsSL --retry 3 "$TEMPLATE_URL" -o "$SETTINGS"
    echo "    Template installed. It pre-allows only read-only/inspect tools;"
    echo "    add allow rules for exact commands you need."
fi

echo
echo "Done. Run: claude"
echo "Place real credentials in ~/.secure-credentials/master.env or via \`claude\` login."
