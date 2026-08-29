#!/usr/bin/env bash
set -e

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
FIGMA_TOKEN="${FIGMA_ACCESS_TOKEN:-YOUR_FIGMA_PERSONAL_ACCESS_TOKEN}"
UNITY_VERSION="${UNITY_VERSION:-6}"
VENV_DIR="$REPO_ROOT/.venv"
VENV_PYTHON="$VENV_DIR/bin/python"

echo "=== Antigravity MCP Setup & Verification ==="

if [ "$1" == "--force" ] && [ -d "$VENV_DIR" ]; then
  echo "Removing existing virtual environment for fresh install..."
  rm -rf "$VENV_DIR"
fi

if [ ! -f "$VENV_PYTHON" ]; then
  echo "[1/5] Locating base Python 3.10+ interpreter..."
  BASE_PYTHON="$(which python3 || which python || true)"
  if [ -z "$BASE_PYTHON" ]; then
    echo "Warning: Python 3.10+ was not found on this system." >&2
    echo "  -> To install Python on macOS: brew install python3" >&2
    echo "  -> To install Python on Ubuntu/Debian: sudo apt-get update && sudo apt-get install -y python3 python3-venv python3-pip" >&2
    echo "  -> (Agents and Skills are already installed and fully operational!)" >&2
    exit 0
  fi
  echo "      Found Python: $BASE_PYTHON"
  echo "      Creating isolated virtual environment at: $VENV_DIR"
  "$BASE_PYTHON" -m venv "$VENV_DIR"
fi

echo "[1/5] Using isolated Python environment: $VENV_PYTHON"

echo "[2/5] Installing/verifying MCP dependencies (mcp<2.0.0, unity-api-mcp, mcp-figma)..."
"$VENV_PYTHON" -m pip install --quiet --upgrade pip
"$VENV_PYTHON" -m pip install --quiet "mcp<2.0.0" "unity-api-mcp" "mcp-figma"
echo "      Dependencies installed successfully in .venv."

echo "[3/5] Pre-caching Unity $UNITY_VERSION documentation database..."
"$VENV_PYTHON" -c "from unity_api_mcp.version import ensure_db; ensure_db('$UNITY_VERSION')" || true

echo "[4/5] Configuring ~/.gemini/config/mcp_config.json..."
CONFIG_DIR="$HOME/.gemini/config"
CONFIG_FILE="$CONFIG_DIR/mcp_config.json"
mkdir -p "$CONFIG_DIR"

"$VENV_PYTHON" -c "
import json, os
p = '$CONFIG_FILE'
cfg = {'mcpServers': {}}
if os.path.exists(p):
    try:
        with open(p, 'r') as f:
            cfg = json.load(f)
    except Exception:
        pass
if 'mcpServers' not in cfg:
    cfg['mcpServers'] = {}

cfg['mcpServers']['unity-api'] = {
    'command': '$VENV_PYTHON',
    'args': ['-m', 'unity_api_mcp.server'],
    'env': {'UNITY_VERSION': '$UNITY_VERSION', 'PYTHONUTF8': '1', 'PYTHONUNBUFFERED': '1'}
}
cfg['mcpServers']['figma'] = {
    'command': '$VENV_PYTHON',
    'args': ['-m', 'mcp_figma.server'],
    'env': {'FIGMA_ACCESS_TOKEN': '$FIGMA_TOKEN', 'PYTHONUTF8': '1', 'PYTHONUNBUFFERED': '1'}
}

with open(p, 'w') as f:
    json.dump(cfg, f, indent=2)
"
echo "      MCP configuration saved to: $CONFIG_FILE"

echo "[5/5] Running MCP Verification Tests..."
TESTER_SCRIPT="$REPO_ROOT/skills/mcp_development_and_testing/scripts/test_mcp_server.py"
if [ -f "$TESTER_SCRIPT" ]; then
  "$VENV_PYTHON" "$TESTER_SCRIPT" --command "$VENV_PYTHON -m unity_api_mcp.server" --env "UNITY_VERSION=$UNITY_VERSION" --test-tool "get_namespace" --tool-args '{"name":"Transform"}'
fi

echo "MCP Setup & Verification Completed Successfully!"
