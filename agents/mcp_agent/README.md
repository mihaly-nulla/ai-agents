# MCP Agent

This directory defines the **MCP Specialist Agent** — the Model Context Protocol architect and diagnostics engineer.

## Structure
- [agent.md](./agent.md): Main agent configuration and system prompt with YAML frontmatter.

## Usage
- **Agent Switcher**: Use `/agents` to switch to `mcp_agent` for MCP server development, troubleshooting, and tool authoring.
- **Subagent Invocation**: Can be invoked dynamically to build, configure, or test MCP servers.
- **Automated Verification**: Employs rigorous JSON-RPC test suites before approving MCP server configurations.

## Related Skills
- [mcp_development_and_testing](../../skills/mcp_development_and_testing/SKILL.md): MCP creation guidelines, FastMCP / TypeScript templates, and automated test runners.
- [mcp_research](../../skills/mcp_research/SKILL.md): Discovering external MCP servers and querying live resources.
