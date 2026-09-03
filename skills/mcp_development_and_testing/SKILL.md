---
name: mcp_development_and_testing
description: >-
  Comprehensive guide, templates, and testing tools for creating, configuring,
  debugging, and testing Model Context Protocol (MCP) servers across Python,
  TypeScript, and Stdio/SSE transports.
---

# Model Context Protocol (MCP) Development and Testing Skill

This skill provides step-by-step procedures for scaffolding, developing, configuring, and verifying Model Context Protocol (MCP) servers.

---

## 1. Creating an MCP Server

### Python FastMCP Approach
1. Install dependencies:
   ```bash
   pip install "mcp<2.0.0"
   ```
2. Reference the template:
   [python_fastmcp_server.py](./examples/python_fastmcp_server.py)
3. Ensure all logging outputs go to `sys.stderr`.

### Node.js / TypeScript Approach
1. Install official SDK:
   ```bash
   npm install @modelcontextprotocol/sdk zod
   ```
2. Reference the template:
   [node_mcp_server.ts](./examples/node_mcp_server.ts)
3. Ensure logging outputs use `console.error()`.

---

## 2. Registering in MCP Configuration

Add the server entry to `~/.gemini/config/mcp_config.json` (Global) or project-specific configs:

```json
{
  "mcpServers": {
    "my-server-id": {
      "command": "python",
      "args": ["-u", "path/to/server.py"],
      "env": {
        "ENV_VAR_KEY": "value"
      }
    }
  }
}
```

---

## 3. Automated Verification and Testing

Always test the MCP server using the automated verification harness:

```bash
python ~/.gemini/config/plugins/dev-agents-plugin/skills/mcp_development_and_testing/scripts/test_mcp_server.py --command "<command>" [--env KEY=VALUE] [--test-tool <tool_name>] [--tool-args '<json_args>']
```

The test runner will verify:
- [x] Process launch and stdio communication
- [x] `initialize` handshake and capability exchange
- [x] `notifications/initialized` receipt
- [x] `tools/list` schema and description discovery
- [x] Optional `tools/call` execution with parameter assertions
- [x] `resources/list` and `prompts/list` support
- [x] Clean termination without stdout pollution

---

## 4. Troubleshooting Reference

For deep troubleshooting, review:
[mcp_troubleshooting.md](./references/mcp_troubleshooting.md)
