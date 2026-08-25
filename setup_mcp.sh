#!/usr/bin/env bash
set -e

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
FIGMA_TOKEN="${FIGMA_ACCESS_TOKEN:-YOUR_FIGMA_PERSONAL_ACCESS_TOKEN}"
UNITY_VERSION="${UNITY_VERSION:-6}"

echo "=== Antigravity MCP Setup & Verification ==="

PYTHON_EXE="$(which python3 || which python || true)"
if [ -z "$PYTHON_EXE" ]; then
  echo "Error: Python 3.10+ was not found on PATH." >&2
  exit 1
fi

echo "[1/5] Using Python interpreter: $PYTHON_EXE"

echo "[2/5] Installing MCP dependencies (mcp<2.0.0, unity-api-mcp, mcp-figma)..."
"$PYTHON_EXE" -m pip install --quiet "mcp<2.0.0" "unity-api-mcp" "mcp-figma"

echo "[3/5] Pre-caching Unity $UNITY_VERSION documentation database..."
"$PYTHON_EXE" -c "from unity_api_mcp.version import ensure_db; ensure_db('$UNITY_VERSION')" || true

echo "[4/5] Configuring ~/.gemini/config/mcp_config.json..."
CONFIG_DIR="$HOME/.gemini/config"
CONFIG_FILE="$CONFIG_DIR/mcp_config.json"
mkdir -p "$CONFIG_DIR"

"$PYTHON_EXE" -c "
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
    'command': '$PYTHON_EXE',
    'args': ['-m', 'unity_api_mcp.server'],
    'env': {'UNITY_VERSION': '$UNITY_VERSION', 'PYTHONUTF8': '1', 'PYTHONUNBUFFERED': '1'}
}
cfg['mcpServers']['figma'] = {
    'command': '$PYTHON_EXE',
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
  "$PYTHON_EXE" "$TESTER_SCRIPT" --command "$PYTHON_EXE -m unity_api_mcp.server" --env "UNITY_VERSION=$UNITY_VERSION" --test-tool "get_namespace" --tool-args '{"name":"Transform"}'
fi

echo "MCP Setup & Verification Completed Successfully!"
