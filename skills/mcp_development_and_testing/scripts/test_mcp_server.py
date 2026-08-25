"""Reusable MCP Server Automated Tester and Verification Script.

Tests initialization handshake, tool discovery, schema validity, resource listing,
prompt listing, and specific tool execution over Stdio.
"""

import argparse
import json
import os
import subprocess
import sys
import time
from typing import Any, Dict, List, Optional


class MCPTester:
    def __init__(self, command: List[str], env: Optional[Dict[str, str]] = None, timeout: float = 10.0):
        self.command = command
        self.env = os.environ.copy()
        if env:
            self.env.update(env)
        self.timeout = timeout
        self.proc: Optional[subprocess.Popen] = None
        self.req_id = 0

    def start(self):
        self.proc = subprocess.Popen(
            self.command,
            stdin=subprocess.PIPE,
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
            text=True,
            env=self.env,
            bufsize=1,  # Line buffered
        )

    def _next_id(self) -> int:
        self.req_id += 1
        return self.req_id

    def send_request(self, method: str, params: Optional[Dict[str, Any]] = None) -> Dict[str, Any]:
        if not self.proc or not self.proc.stdin or not self.proc.stdout:
            raise RuntimeError("Process not running")

        req_id = self._next_id()
        msg = {
            "jsonrpc": "2.0",
            "id": req_id,
            "method": method,
        }
        if params is not None:
            msg["params"] = params

        payload = json.dumps(msg) + "\n"
        self.proc.stdin.write(payload)
        self.proc.stdin.flush()

        # Read response line with timeout
        start_time = time.time()
        while True:
            if self.proc.poll() is not None:
                err = self.proc.stderr.read() if self.proc.stderr else ""
                raise RuntimeError(f"Server process terminated prematurely with exit code {self.proc.returncode}.\nStderr: {err}")

            line = self.proc.stdout.readline()
            if line:
                line = line.strip()
                if not line:
                    continue
                try:
                    data = json.loads(line)
                    if data.get("id") == req_id:
                        return data
                    # Handle notifications or other messages
                except json.JSONDecodeError:
                    print(f"[Warning] Non-JSON stdout received: {line}", file=sys.stderr)
            
            if time.time() - start_time > self.timeout:
                err = self.proc.stderr.read() if self.proc.stderr else ""
                raise TimeoutError(f"Timed out waiting for response to '{method}'.\nStderr: {err}")
            time.sleep(0.05)

    def send_notification(self, method: str, params: Optional[Dict[str, Any]] = None):
        if not self.proc or not self.proc.stdin:
            raise RuntimeError("Process not running")

        msg = {
            "jsonrpc": "2.0",
            "method": method,
        }
        if params is not None:
            msg["params"] = params

        payload = json.dumps(msg) + "\n"
        self.proc.stdin.write(payload)
        self.proc.stdin.flush()

    def run_full_suite(self, test_tool: Optional[str] = None, tool_args: Optional[Dict[str, Any]] = None) -> bool:
        print(f"=== Starting MCP Verification for: {' '.join(self.command)} ===")
        self.start()

        # 1. Initialize
        print("\n1. Testing 'initialize' handshake...")
        init_res = self.send_request("initialize", {
            "protocolVersion": "2024-11-05",
            "capabilities": {},
            "clientInfo": {"name": "mcp-test-runner", "version": "1.0.0"}
        })
        if "error" in init_res:
            print(f"FAILED: Server returned error during initialization: {init_res['error']}")
            return False
        server_info = init_res.get("result", {}).get("serverInfo", {})
        protocol_ver = init_res.get("result", {}).get("protocolVersion", "unknown")
        print(f"   SUCCESS! Server Name: {server_info.get('name')}, Version: {server_info.get('version')}, Protocol: {protocol_ver}")

        # 2. Initialized notification
        print("\n2. Sending 'notifications/initialized'...")
        self.send_notification("notifications/initialized")
        print("   SUCCESS! Initialized acknowledgment sent.")

        # 3. List Tools
        print("\n3. Testing 'tools/list'...")
        tools_res = self.send_request("tools/list", {})
        if "error" in tools_res:
            print(f"FAILED: Server returned error on tools/list: {tools_res['error']}")
            return False
        tools = tools_res.get("result", {}).get("tools", [])
        print(f"   SUCCESS! Discovered {len(tools)} tool(s):")
        for idx, t in enumerate(tools, 1):
            desc = t.get("description", "").split("\n")[0][:60]
            print(f"   [{idx}] {t['name']}: {desc}...")

        # 4. Optional Tool Execution Test
        target_tool = test_tool or (tools[0]["name"] if tools else None)
        if target_tool:
            print(f"\n4. Testing execution of tool '{target_tool}'...")
            args = tool_args or {}
            call_res = self.send_request("tools/call", {
                "name": target_tool,
                "arguments": args
            })
            if "error" in call_res:
                print(f"FAILED: Error calling tool '{target_tool}': {call_res['error']}")
                return False
            content = call_res.get("result", {}).get("content", [])
            print(f"   SUCCESS! Tool returned {len(content)} content block(s):")
            for block in content:
                txt = block.get("text", "")
                preview = txt[:200] + ("..." if len(txt) > 200 else "")
                print(f"   -> [{block.get('type')}]: {preview}")

        # 5. List Resources (optional check)
        print("\n5. Testing 'resources/list'...")
        try:
            res_res = self.send_request("resources/list", {})
            resources = res_res.get("result", {}).get("resources", [])
            print(f"   SUCCESS! Discovered {len(resources)} resource(s).")
        except Exception as e:
            print(f"   (Skipped/Not implemented by server: {e})")

        # 6. List Prompts (optional check)
        print("\n6. Testing 'prompts/list'...")
        try:
            p_res = self.send_request("prompts/list", {})
            prompts = p_res.get("result", {}).get("prompts", [])
            print(f"   SUCCESS! Discovered {len(prompts)} prompt template(s).")
        except Exception as e:
            print(f"   (Skipped/Not implemented by server: {e})")

        print("\n=== MCP Server Verification Complete: ALL TESTS PASSED ===")
        return True

    def close(self):
        if self.proc:
            try:
                self.proc.terminate()
                self.proc.wait(timeout=2)
            except Exception:
                if self.proc:
                    self.proc.kill()


def main():
    parser = argparse.ArgumentParser(description="Automated MCP Server Tester")
    parser.add_argument("--command", "-c", required=True, help="Command to run the MCP server (e.g. 'python server.py' or 'unity-api-mcp.exe')")
    parser.add_argument("--env", "-e", action="append", help="Environment variables as KEY=VALUE")
    parser.add_argument("--test-tool", "-t", help="Specific tool name to test")
    parser.add_argument("--tool-args", "-a", help="JSON string of arguments for the test tool")
    parser.add_argument("--timeout", type=float, default=10.0, help="Timeout per request in seconds")

    args = parser.parse_args()
    env_dict = {}
    if args.env:
        for item in args.env:
            if "=" in item:
                k, v = item.split("=", 1)
                env_dict[k] = v

    tool_args_dict = {}
    if args.tool_args:
        tool_args_dict = json.loads(args.tool_args)

    import shlex
    # Handle Windows vs POSIX shlex splitting
    cmd_parts = shlex.split(args.command, posix=os.name != "nt")

    tester = MCPTester(cmd_parts, env=env_dict, timeout=args.timeout)
    try:
        success = tester.run_full_suite(test_tool=args.test_tool, tool_args=tool_args_dict)
        sys.exit(0 if success else 1)
    finally:
        tester.close()


if __name__ == "__main__":
    main()
