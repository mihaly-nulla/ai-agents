#!/usr/bin/env bash
set -e

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PLUGIN_DIR="$HOME/.gemini/config/plugins/dev-agents-plugin"
AGENTS_DIR="$HOME/.gemini/config/agents"

echo "Installing Dev Agents Plugin into Antigravity..."

mkdir -p "$PLUGIN_DIR/agents" "$PLUGIN_DIR/skills" "$AGENTS_DIR"

cp "$REPO_ROOT/plugin.json" "$PLUGIN_DIR/plugin.json"
cp "$REPO_ROOT/installed_version.json" "$PLUGIN_DIR/installed_version.json"
cp -r "$REPO_ROOT/skills/"* "$PLUGIN_DIR/skills/"

for folder in "$REPO_ROOT/agents"/*; do
  if [ -d "$folder" ] && [ -f "$folder/agent.md" ]; then
    agent_name="$(basename "$folder")"
    cp "$folder/agent.md" "$PLUGIN_DIR/agents/${agent_name}.md"
    cp "$folder/agent.md" "$AGENTS_DIR/${agent_name}.md"
    echo "  -> Installed agent: $agent_name"
  fi
done

echo "Plugin successfully installed into: $PLUGIN_DIR"

if [ "$1" != "--skip-mcp" ]; then
  echo ""
  if [ -f "$REPO_ROOT/setup_mcp.sh" ]; then
    chmod +x "$REPO_ROOT/setup_mcp.sh"
    "$REPO_ROOT/setup_mcp.sh"
  fi
fi
