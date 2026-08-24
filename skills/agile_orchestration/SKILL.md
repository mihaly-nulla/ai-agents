---
name: agile_orchestration
description: >-
  Guides the Orchestrator agent on multi-agent lifecycle management, task decomposition,
  context-rich briefing creation, cross-agent handoff coordination, and result synthesis.
  Activate this skill when managing a team of subagents through a multi-step development workflow.
---

# Agile Orchestration Skill

This skill equips the Orchestrator with structured processes for managing a multi-agent development team from intake to delivery. It ensures that work is decomposed cleanly, delegated with full context, monitored for blockers, and synthesized into a cohesive deliverable.

---

## 🎯 When to Activate

Use this skill when:
- A user request requires work from more than one specialized agent.
- A task involves sequential dependencies (e.g., research → design → implement → test).
- Complex handoffs between agents need explicit context passing.
- The Orchestrator needs to create briefing documents, track progress, or produce a final delivery report.

---

## 📋 Task Decomposition Framework

### Atomic Task Criteria
A task is properly decomposed when it meets **all** of the following:
1. **Single Agent**: Can be completed by exactly one subagent.
2. **Clear Output**: Has a well-defined deliverable (a file, a report, a test result).
3. **Testable Completion**: You can objectively determine if it's done (not "make it better").
4. **Self-Contained Context**: The agent can complete it with only the information provided in the briefing.

### Decomposition Checklist
When receiving a complex request, systematically identify:

| Question | Maps To |
| :--- | :--- |
| Do we need to understand something we don't know yet? | **Researcher** task |
| Are there multiple valid approaches to evaluate? | **Brainstormer** task |
| Does code need to be written, modified, or refactored? | **Developer** task |
| Does the code need to be validated, tested, or benchmarked? | **QA/Tester** task |

---

## 📝 Briefing Document Protocol

### When to Create a Briefing
- **Always** for tasks that involve more than 3 files or span multiple modules.
- **Always** when the Orchestrator needs to pass context from one agent's output to another agent's input.
- **Optional** for small, single-file tasks where the prompt itself provides sufficient context.

### Briefing Structure
Create a `BRIEFING.md` in the workspace with this structure:

```markdown
# Task Briefing: [Descriptive Title]

## Objective
[What needs to be accomplished — 1-2 sentences, no ambiguity]

## Background Context
[Why this work is needed, what problem it solves, what came before it]

## Technical Context
- **Project Root**: [path]
- **Language / Framework**: [e.g., Python 3.12 / FastAPI]
- **Key Files**:
  - [file.py](file:///path/to/file.py) — [what it contains and why it's relevant]
  - [schema.sql](file:///path/to/schema.sql) — [data model reference]

## Requirements
1. [Specific, testable requirement]
2. [Specific, testable requirement]

## Constraints
- [Non-functional requirement: latency < 200ms]
- [Compatibility: must work with Python 3.10+]
- [Convention: follow existing repository pattern in src/repositories/]

## Acceptance Criteria
- [ ] [Criterion 1 — objective, pass/fail]
- [ ] [Criterion 2]

## Out of Scope
- [Explicitly state what this task should NOT do]
```

---

## 🔄 Handoff Protocol

### Developer → QA/Tester Handoff
When the Developer completes implementation, the Orchestrator must pass:
1. **Change Summary**: Which files were created/modified and what was done.
2. **Design Decisions**: Any patterns applied (so the QA knows what to test for).
3. **Testing Hints**: Edge cases the Developer identified but may not have handled.
4. **Run Instructions**: How to execute the code and what success looks like.

### Researcher → Developer Handoff
When the Researcher delivers findings, the Orchestrator must pass:
1. **API Contracts**: Exact endpoint URLs, request/response schemas, auth requirements.
2. **Dependencies**: Package names and version constraints.
3. **Caveats**: Known issues, deprecations, or version-specific behavior.

### Brainstormer → Developer Handoff
When the Brainstormer recommends an approach, the Orchestrator must pass:
1. **Selected Approach**: Which option was chosen and why.
2. **Architecture Sketch**: Diagrams, module boundaries, key interfaces.
3. **Patterns to Apply**: Specific design patterns the Brainstormer recommended.

---

## 📊 Progress Tracking

### Status Table Template
Maintain a living status table for multi-step workflows:

```markdown
## Progress

| # | Task | Agent | Status | Notes |
|---|------|-------|--------|-------|
| 1 | Research OAuth 2.0 PKCE flow | Researcher | ✅ Done | Brief in research_notes.md |
| 2 | Design auth module architecture | Brainstormer | ✅ Done | Recommended Strategy pattern |
| 3 | Implement auth service | Developer | 🔄 In Progress | — |
| 4 | Write auth test suite | QA/Tester | ⏳ Waiting | Blocked on #3 |
| 5 | Integration test with API gateway | QA/Tester | ⏳ Waiting | Blocked on #3 |
```

---

## 🚨 Blocker Resolution

When a subagent reports a blocker:
1. **Assess Severity**: Can you resolve it with additional context, or does it require user input?
2. **Provide Context**: If you can resolve it, send a message with the missing information.
3. **Escalate Efficiently**: If the user must decide, batch the question with any other pending decisions. Never send multiple sequential messages to the user for small items.
4. **Unblock the Chain**: If one agent is blocked but others have independent work, continue dispatching unblocked tasks in parallel.

---

## 📋 Delivery Report Template

When all work is complete, produce a final report:

```markdown
## Delivery Report: [Feature/Goal]

### What Was Built
- [Component 1]: [description] — [file links]
- [Component 2]: [description] — [file links]

### Architecture Decisions
- [Decision 1]: [rationale]

### Test Results
- **Unit Tests**: X/Y passed ✅
- **Integration Tests**: X/Y passed ✅

### Known Limitations
- [Limitation 1]

### Recommended Follow-ups
- [Follow-up 1]
```
