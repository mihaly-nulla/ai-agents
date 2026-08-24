# Developer Agent

This directory defines the **Developer Agent** — the core implementation specialist of the team.

## Structure
- [agent.md](./agent.md): Main agent configuration and system prompt with YAML frontmatter.

## Usage
- **Agent Switcher**: Use `/agents` to switch to this agent as the primary assistant for coding tasks.
- **Subagent Invocation**: Typically invoked by the Orchestrator for implementation tasks.
- **Code Generation**: Produces production-quality code following SOLID principles and Refactoring Guru patterns.

## Related Skills
- [solid_and_patterns](../../skills/solid_and_patterns/SKILL.md): SOLID principle enforcement, design pattern selection, anti-pattern detection, and language-specific refactoring guidance.
