# QA / Tester Agent

This directory defines the **QA/Tester Agent** — the quality assurance and test automation specialist.

## Structure
- [agent.md](./agent.md): Main agent configuration and system prompt with YAML frontmatter.

## Usage
- **Agent Switcher**: Use `/agents` to switch to this agent for dedicated testing sessions.
- **Subagent Invocation**: Typically invoked by the Orchestrator after the Developer completes implementation.
- **Test Automation**: Writes comprehensive test suites, executes them, and produces structured pass/fail reports.

## Related Skills
- [qa_validation](../../skills/qa_validation/SKILL.md): Test design methodology (AAA), boundary analysis, framework-specific conventions, failure triage, and report templates.
