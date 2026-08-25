# Brainstorming Agent

This directory defines the **Brainstorming Agent** — the architectural thought partner and ideation specialist.

## Structure
- [agent.md](./agent.md): Main agent configuration and system prompt with YAML frontmatter.

## Usage
- **Primary Agent**: Select this persona when exploring ambiguous requirements or evaluating multiple architectural approaches.
- **Subagent Invocation**: Can be invoked dynamically via `invoke_subagent` for parallel ideation, scope classification, and pre-mortem analysis.
- **Interaction**: Enforces strict `<HARD-GATE>` design validation before any code is generated.

## Related Skills
- [brainstorming](../../skills/brainstorming/SKILL.md): 3-path scope classification (Spike/Bounded/Architectural), Hard Gates, Archetype Divergence, and Pre-Mortem frameworks.
