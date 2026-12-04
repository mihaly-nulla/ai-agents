#!/usr/bin/env bash
set -e

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_ROOT="$HOME/.gemini/config"
PLUGIN_DIR="$CONFIG_ROOT/plugins/dev-agents-plugin"
AGENTS_DIR="$CONFIG_ROOT/agents"

IS_DEV=false
SKIP_MCP=false
SKIP_UNITY=false
UPDATE=false

for arg in "$@"; do
  case $arg in
    --dev|--symlink)
      IS_DEV=true
      shift
      ;;
    --skip-mcp)
      SKIP_MCP=true
      shift
      ;;
    --skip-unity)
      SKIP_UNITY=true
      shift
      ;;
    --update)
      UPDATE=true
      shift
      ;;
  esac
done

echo "=== Antigravity Dev-Agents Plugin Installer ==="
if [ "$IS_DEV" = true ]; then
  echo "[Mode: Dev / Live Symlinks]"
else
  echo "[Mode: Standard Copy]"
fi

# 1. Update from git if requested
if [ "$UPDATE" = true ]; then
  echo ""
  echo "[1/4] Pulling latest repository updates..."
  git -C "$REPO_ROOT" pull --ff-only || echo "Warning: git pull failed"
fi

# 2. Destination directories
echo ""
echo "[2/4] Initializing destination directories..."
mkdir -p "$PLUGIN_DIR/agents" "$AGENTS_DIR"

# 3. Manifests & Skills
echo ""
echo "[3/4] Installing plugin manifests and procedural skills..."
cp "$REPO_ROOT/plugin.json" "$PLUGIN_DIR/plugin.json"
cp "$REPO_ROOT/installed_version.json" "$PLUGIN_DIR/installed_version.json"

DEST_SKILLS="$PLUGIN_DIR/skills"
if [ "$IS_DEV" = true ]; then
  rm -rf "$DEST_SKILLS"
  ln -s "$REPO_ROOT/skills" "$DEST_SKILLS"
  echo "      Created symlink: $DEST_SKILLS -> $REPO_ROOT/skills"
else
  mkdir -p "$DEST_SKILLS"
  cp -r "$REPO_ROOT/skills/"* "$DEST_SKILLS/"
  echo "      Copied skills to: $DEST_SKILLS"
fi

# 4. Agent Personas
echo ""
echo "[4/4] Installing specialized agent personas..."
for folder in "$REPO_ROOT/agents"/*; do
  if [ -d "$folder" ] && [ -f "$folder/agent.md" ]; then
    agent_name="$(basename "$folder")"
    cp "$folder/agent.md" "$PLUGIN_DIR/agents/${agent_name}.md"
    cp "$folder/agent.md" "$AGENTS_DIR/${agent_name}.md"
    echo "  -> Installed agent: $agent_name"
  fi
done

echo ""
echo "✔ Plugin & Agents installed successfully into: $PLUGIN_DIR"
echo "Antigravity will automatically detect all personas and procedural playbooks."

# 5. MCP Setup
if [ "$SKIP_MCP" = false ]; then
  echo ""
  if [ -f "$REPO_ROOT/setup_mcp.sh" ]; then
    chmod +x "$REPO_ROOT/setup_mcp.sh"
    "$REPO_ROOT/setup_mcp.sh"
  fi
fi

# 6. Unity CLI & Antigravity Unity Skills
if [ "$SKIP_UNITY" = false ]; then
  echo ""
  echo "Configuring Unity CLI & Antigravity Unity skills..."
  if ! command -v unity >/dev/null 2>&1; then
    echo "      Unity CLI not found. Installing via unity.com/install.sh..."
    curl -fsSL https://unity.com/install.sh | bash || echo "Warning: Could not install Unity CLI automatically."
    export PATH="$HOME/.local/bin:$HOME/.unity/bin:$PATH"
  fi
  if command -v unity >/dev/null 2>&1; then
    unity skill install antigravity -y || echo "Warning: Failed to install Unity skills for Antigravity."
    if command -v agy >/dev/null 2>&1; then
      agy plugin install https://github.com/Unity-Technologies/unity-agent-plugin || true
    fi
  fi
fi

echo ""
echo "Setup complete! You're ready to build with Antigravity."
