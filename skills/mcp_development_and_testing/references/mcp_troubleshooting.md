# MCP Troubleshooting and Best Practices Guide

## 1. Stdout vs Stderr Discipline (Critical)

In Stdio-based MCP servers:
* **Standard Output (`stdout`)** is dedicated exclusively to raw JSON-RPC messages (newlines delimited).
* Any non-JSON text written to `stdout` (e.g. `print("Starting server...")`, `console.log("Ready")`, banner logs, third-party libraries printing warnings) will corrupt the protocol stream and break communication.
* **Fix**: Route all debugging, warnings, and informational logs strictly to `stderr`:
  * Python: `print(..., file=sys.stderr)` or configure `logging.basicConfig(stream=sys.stderr)`
  * TypeScript / Node.js: `console.error(...)`

## 2. Command Resolution and PATH on Windows

* If configuring `"command": "my-tool.exe"`, the executable must reside in a directory listed in `$env:PATH`.
* Python `Scripts/` directory (e.g., `AppData\Local\Python\pythoncore-3.14-64\Scripts`) is often omitted from default Windows user PATH.
* **Fixes**:
  1. Add full absolute path in `mcp_config.json` (e.g. `"command": "C:\\Users\\<user>\\AppData\\Local\\Python\\...\\tool.exe"`).
  2. Or invoke via Python interpreter: `"command": "python", "args": ["-m", "tool_module"]`.
  3. Or copy / shim the binary into an existing PATH directory (e.g. `.gemini/antigravity/bin` or `AppData\Local\Python\bin`).

## 3. FastMCP and MCP SDK Version Compatibility (Python)

* Legacy packages and servers built for FastMCP 1.x use:
  ```python
  from mcp.server.fastmcp import FastMCP
  ```
  This is present in `mcp < 2.0.0` (e.g. `mcp==1.29.0`).
* In modern `mcp` 2.x ecosystems, FastMCP is decoupled into standalone `fastmcp` or updated import structures.
* If encountering `ModuleNotFoundError: No module named 'mcp.server.fastmcp'`, pin `pip install "mcp<2.0.0"`.

## 4. Line Buffering / Flushing

* Ensure stdin/stdout are not blocking due to buffering.
* Python: run with `-u` (unbuffered) or pass `flush=True` / `bufsize=0` / `bufsize=1`.
* In Node.js, `process.stdout` in child processes or pipes handles flush on newline.

## 5. Schema Validation

* Every tool must supply a valid JSON Schema for `inputSchema` (`"type": "object"`).
* Avoid missing `required` lists or un-typed parameters that confuse the LLM during function calling.
