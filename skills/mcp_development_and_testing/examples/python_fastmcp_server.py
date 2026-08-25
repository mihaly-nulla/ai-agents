"""Production Template for a Python MCP Server using FastMCP.

Requirements:
    pip install "mcp<2.0.0"
    (or modern fastmcp package)

Run:
    python python_fastmcp_server.py
"""

import sys
from mcp.server.fastmcp import FastMCP

# Initialize FastMCP server
mcp = FastMCP(
    "custom-mcp-server",
    instructions="Custom MCP server providing specialized utilities and tools."
)

@mcp.tool()
def calculate_sum(a: float, b: float) -> float:
    """Calculate the sum of two numbers.
    
    Args:
        a: First number
        b: Second number
    """
    # CRITICAL: Always log to stderr, NEVER use print() to stdout
    print(f"[DEBUG] calculate_sum called with {a} and {b}", file=sys.stderr)
    return a + b

@mcp.tool()
def lookup_info(key: str) -> str:
    """Look up system or domain information by key.
    
    Args:
        key: Lookup key
    """
    print(f"[DEBUG] lookup_info called with key: {key}", file=sys.stderr)
    data = {
        "status": "healthy",
        "version": "1.0.0",
        "environment": "production"
    }
    return data.get(key, f"Key '{key}' not found.")

@mcp.resource("custom://info/{topic}")
def get_topic_info(topic: str) -> str:
    """Provide structured static or dynamic resource content."""
    return f"Information and details regarding topic: {topic}"

@mcp.prompt("analyze-code")
def code_analysis_prompt(code: str) -> str:
    """Generate a prompt template for code analysis."""
    return f"Please analyze the following code for performance and security:\n\n{code}"

if __name__ == "__main__":
    # Runs the stdio transport by default
    mcp.run()
