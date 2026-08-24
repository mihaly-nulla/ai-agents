# Brainstorming Agent

This directory defines the **Brainstorming Agent** for Antigravity.

## Structure
- [agent.md](file:///home/thiagocr/.containers/antigravitybox/.agents/agents/brainstorming/agent.md): Main agent configuration and system prompt with YAML frontmatter.

## Usage
- **Agent Switcher**: Use `/agents` in the Antigravity CLI or IDE to switch to this agent as the primary assistant.
- **Subagent Invocation**: Can be invoked as a subagent by the parent agent or via `invoke_subagent` for parallel ideation tasks.
- **Commands**: Pair with `/plan` or `/grill-me` for interactive requirement discovery and design interviews.
