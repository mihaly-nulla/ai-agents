# Researcher Agent

This directory defines the **Researcher Agent** — the knowledge engine and intelligence analyst of the team.

## Structure
- [agent.md](./agent.md): Main agent configuration and system prompt with YAML frontmatter.

## Usage
- **Agent Switcher**: Use `/agents` to switch to this agent for dedicated research tasks.
- **Subagent Invocation**: Typically invoked by the Orchestrator when external information is needed before implementation.
- **MCP Integration**: Prioritizes MCP server queries over web search for internal or project-specific data.

## Related Skills
- [mcp_research](../../skills/mcp_research/SKILL.md): MCP discovery protocols, web search query construction, source verification, and technical brief templates.
