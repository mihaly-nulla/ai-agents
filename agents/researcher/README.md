# Researcher Agent

This directory defines the **Researcher Agent** — the technical intelligence specialist of the team.

## Structure
- [agent.md](./agent.md): Main agent configuration and system prompt with YAML frontmatter.

## Usage
- **Primary Agent**: Select this persona for dedicated investigation, library evaluations, or API research.
- **Subagent Invocation**: Can be invoked dynamically via `invoke_subagent` for parallel, non-blocking background research.
- **Persistent Deliverable**: Captures verified findings in durable markdown files in the workspace (e.g. `docs/research/` or `research_notes.md`).

## Related Skills
- [mcp_research](../../skills/mcp_research/SKILL.md): MCP discovery protocols, primary-source claim tracing, 4-tier source hierarchy, and technical brief scribing.
