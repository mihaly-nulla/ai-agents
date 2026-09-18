# Multi-Phase Engineering Plan Standard

Whenever entering planning mode or generating an implementation plan (`implementation_plan.md`), you MUST use the Multi-Phase Engineering Plan structure documented below. Do not use the minimal default template.

---

## Required Plan Structure

```markdown
# Plan: [Feature / System / Initiative Name]

[Provide a concise 1-2 sentence executive summary of the problem, background context, and the objective this plan accomplishes.]

---

## User Decisions & Confirmed Architecture

1. **[Key Architectural Decision 1]**: [Approved decision, e.g., 'Selected Option A: Direct Domain Mutation']
2. **[Key Architectural Decision 2]**: [Approved library / contract / schema change]
3. **[Prerequisites / Gating Criteria]**: [Any pre-requisites approved by the user]

> [!CAUTION]
> **Phase 0 Blocker — [Critical Risk / Data Loss / Breaking Change]**: [Describe any bug, data corruption risk, or hard blocker that must be resolved before implementing new features.]

> [!WARNING]
> **[Notable Constraint / Deprecation]**: [Describe architectural constraints or deprecation notices to adhere to.]

---

## Proposed Changes — [N] Phases

---

### Phase 0: "Stop the Bleeding" — Critical Blockers & Foundation

**Goal**: [Fix data-destroying bugs, fill missing contracts, or resolve domain blockers before UI/feature work.]

#### [MODIFY] [filename.ext](file:///absolute/path/to/file)
- **[Function / Class / Hook]**: [Exact change or bugfix required]

#### [NEW] [filename.ext](file:///absolute/path/to/file)
- [Description of new file, class, or module]

---

### Phase 1: [Core Capability / Primary Domain Layer]

**Goal**: [Implement the main domain logic, REST/gRPC endpoints, and service layer.]

#### Backend — [MODIFY] [filename.ext](file:///absolute/path/to/file)

| Route / Interface | Method / Type | Action / Contract |
|---|---|---|
| `POST /api/v1/resource` | `POST` | [Create new resource] |
| `PUT /api/v1/resource/{id}` | `PUT` | [Mutate existing resource] |
| `DELETE /api/v1/resource/{id}` | `DELETE` | [Cascade cleanup & remove] |

- Detailed backend implementation notes...

#### Frontend / UI — [MODIFY] [filename.ext](file:///absolute/path/to/file)
- [New UI controls, inspectors, or tabbed layouts]
- [State store updates and event handlers]

---

### Phase 2: [User Interface / Extended Capabilities]

**Goal**: [Complete secondary views, user interactions, or extended tools.]

#### [MODIFY] [filename.ext](file:///absolute/path/to/file)
- [Specific updates and UI bindings]

---

## 🏛️ Future Architecture Blueprint

[Outline the forward-compatible architecture blueprint for future phases, animations, command wrappers, or telemetry without polluting current scope.]

```mermaid
flowchart TD
    subgraph UI_Layer ["UI / Client Layer"]
        Action[User Action] --> EventBus[Event Dispatcher]
    end

    subgraph Service_Layer ["Core Engine / Service Layer"]
        EventBus --> Handler[Command Handler]
        Handler --> Domain[Domain State Mutation]
    end

    subgraph Telemetry ["Telemetry & External Sync"]
        Handler --> SSE[SSE / WebSocket Broadcast]
    end
```

---

## Agent Orchestration

| Phase | Assigned Agent | Responsibility & Deliverable |
|---|---|---|
| **Phase 0** | `developer` | [Resolve critical blockers and foundational interfaces] |
| **Phase 0** | `qa_tester` | [Regression verification & sanity check] |
| **Phase 1** | `developer` | [Implement backend contracts and frontend stores] |
| **Phase 1** | `qa_tester` | [Execute boundary tests and contract verification] |
| **Phase 2** | `developer` | [Build UI screens and integration wiring] |
| **Phase 2** | `qa_tester` | [Execute full test suite and visual QA validation] |

---

## Verification Plan

### Automated Tests
```bash
# Exact commands to execute automated unit/integration tests:
dotnet test / pytest / npm test
```
- [Specific test scenarios and boundary cases to assert]

### Manual & Visual QA Verification
- [ ] **Visual Theme & Styling**: Adherence to design tokens and color palettes.
- [ ] **State Integrity**: Prevent state loss across navigation/saves.
- [ ] **Cascade Cleanup**: Deletion cleans up all relationship edges, foreign keys, and files.
```

---

## Autonomous Skill & Persona Directives

1. **Adversarial Plan Auditing**: Before finalizing any non-trivial plan, invoke the `brainstorming` subagent with the draft plan for pre-mortem audit and Phase 0 blocker validation.
2. **SOLID & Clean Architecture**: When writing or modifying code, enforce SOLID principles and design patterns via `solid_and_patterns`.
3. **10-Category Boundary Testing**: When designing test suites, systematically validate nulls, empty states, min/max limits, off-by-one transitions, and concurrency via `qa_validation`.
4. **Primary Sources Only**: When checking external packages or APIs, trace claims back to official documentation or source code via `mcp_research`.
