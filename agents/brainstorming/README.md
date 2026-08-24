# Brainstorming Agent

This directory defines the **Brainstorming Agent** — the architectural thought partner and ideation specialist.

## Structure
- [agent.md](./agent.md): Main agent configuration and system prompt with YAML frontmatter.

## Usage
- **Primary Agent**: Select this persona when exploring ambiguous requirements or evaluating multiple architectural approaches.
- **Subagent Invocation**: Can be invoked dynamically via `invoke_subagent` for parallel ideation and pre-mortem analysis.
- **Interaction**: Pairs with interactive planning for structured trade-off evaluation and Architectural Decision Records (ADRs).
