---
name: agile_orchestration
description: >-
  Guides multi-agent lifecycle coordination, atomic task decomposition,
  context-rich briefing creation, cross-agent handoff contracts, adversarial plan auditing,
  and deliverable synthesis.
---

# Agile Orchestration Skill

This skill equips the lead agent with structured procedures for orchestrating multi-agent engineering workflows from intake to verified delivery. It ensures work is partitioned cleanly, delegated with complete context, audited for architectural soundness, and integrated seamlessly.

---

## 🎯 When to Activate

Activate this skill when:
- Coordinating tasks across multiple specialized subagents (Developer, QA, Researcher, Brainstormer).
- Managing multi-step dependency chains (e.g. Research &rarr; Design &rarr; Implement &rarr; Test).
- Constructing formal task briefings (`BRIEFING.md`) or generating delivery reports.
- Creating an `implementation_plan.md` and triggering adversarial plan auditing.

---

## 🛡️ The Plan Generation & Adversarial Audit Protocol

When drafting an implementation plan for non-trivial features or architecture changes:

```mermaid
flowchart TD
    A["Draft implementation_plan.md"] --> B["Invoke 'brainstorming' Subagent<br/>(Adversarial Audit & Pre-Mortem)"]
    B --> C{"Brainstormer Delegation"}
    C -->|Verify APIs & versions| D["researcher agent"]
    C -->|Verify boundaries & edge cases| E["qa_tester agent"]
    D --> B
    E --> B
    B --> F["Brainstormer Audit Verdict"]
    F --> G{"Verdict Status"}
    G -- "🔴 BLOCKED" --> H["Lead Agent Redesigns Plan"]
    H --> B
    G -- "🟡 HARDEN" --> I["Integrate Mitigations into Plan"]
    G -- "🟢 APPROVED" --> J["Present Plan to User for Approval"]
    I --> J
```

1. **Draft Implementation Plan**: Create the initial plan following the template in `samples/implementation_plan_template.md`.
2. **Invoke Brainstormer for Audit**: Call `invoke_subagent` with the `brainstorming` persona, passing the draft plan. Ask for a Devil's Advocate pre-mortem audit and Phase 0 blocker check.
3. **Incorporate Feedback**: Harden the plan with the mitigations and boundary test suggestions provided by the brainstormer.
4. **Present to User**: Present the final hardened plan to the user for sign-off.

---

## 📋 Task Decomposition & Atomic Criteria

A task is properly decomposed when it satisfies **all** of the following:
1. **Single Agent**: Executable by exactly one specialized agent.
2. **Deterministic Deliverable**: Produces a clear output (a file, an ADR, a test suite, a brief).
3. **Objective Completion**: Has measurable pass/fail acceptance criteria.
4. **Self-Contained Context**: Contains all necessary path references and constraints without requiring hidden context.

---

## 📝 Task Briefing Document Schema (`BRIEFING.md`)

When delegating complex multi-module work, write a `BRIEFING.md` in the workspace:

```markdown
# Task Briefing: [Descriptive Feature Title]

## 1. Objective
[1-2 sentence unambiguous statement of what needs to be created or refactored]

## 2. Technical Context
- **Project Root**: [Path]
- **Target Stack**: [e.g. Python 3.12 / FastAPI / SQLAlchemy / .NET 10]
- **Key Reference Files**:
  - [file_path](file:///path/to/file): [Role and architectural relevance]

## 3. Explicit Requirements & Constraints
1. [Functional requirement with boundary expectations]
2. [Constraint: e.g. Zero external HTTP calls in unit tests, strict typing]

## 4. Acceptance Criteria
- [ ] [Measurable criterion 1]
- [ ] [Measurable criterion 2]

## 5. Out of Scope
- [Explicit boundary of what NOT to modify]
```

---

## 🔄 Cross-Agent Handoff Contracts

### 1. Lead / Main &rarr; Brainstormer
- Pass draft `implementation_plan.md`.
- Request pre-mortem failure mode analysis, architectural smell detection, and Phase 0 blocker validation.

### 2. Brainstormer &rarr; Researcher
- Pass technology candidates, library names, or API contracts to verify against primary sources.

### 3. Brainstormer &rarr; QA/Tester
- Pass schema changes or state transitions to verify whether proposed test suites cover high-risk edge cases.

### 4. Researcher &rarr; Developer
- Pass concrete API contracts, endpoint schemas, and library version constraints.
- Highlight version caveats, deprecation notices, and required configuration parameters.

### 5. Brainstormer &rarr; Developer
- Pass selected architectural archetype, domain boundary definitions, and recommended design patterns.
- Pass trade-off notes to clarify why specific alternatives were rejected.

### 6. Developer &rarr; QA/Tester
- Pass exact list of modified/created files and functions.
- Pass edge cases handled vs. edge cases needing validation.
- Pass local execution and test run commands.

---

## 📊 Delivery Synthesis Template

```markdown
## Delivery Report: [Feature / Objective]

### 📦 Implemented Deliverables
- [Component / File](file:///path/to/file): [Summary of implementation]

### 🏛️ Architectural Alignments
- **Design Decisions**: [Key patterns applied and rationale]

### 🧪 Verification Metrics
- **Tests**: X/Y passed ✅
- **Edge Cases Tested**: [Boundaries, null checks, error handling verified]

### 📌 Operational Notes & Follow-ups
- [Any future recommendations or configuration requirements]
```
