# Orchestrator Agent

This directory defines the **Orchestrator Agent** — the lead coordinator of the multi-agent development team.

## Structure
- [agent.md](./agent.md): Main agent configuration and system prompt with YAML frontmatter.

## Usage
- **Primary Agent**: Use as the main entry point for complex multi-step development tasks.
- **Subagent Management**: Spawns and coordinates Developer, QA/Tester, Researcher, and Brainstormer agents.
- **Briefing Documents**: Creates `BRIEFING.md` files in the workspace to pass context between agents.

## Related Skills
- [agile_orchestration](../../skills/agile_orchestration/SKILL.md): Task decomposition, handoff protocols, and delivery report templates.
