---
name: brainstorming
description: >-
  Use before any creative or architectural work—creating features, building components,
  adding functionality, or modifying behavior. Also use for adversarial audits and pre-mortem
  stress-testing of implementation plans before execution.
---

# Brainstorming Ideas Into Designs & Plan Auditing

This skill provides the structured frameworks for validating ideas, exploring architectural trade-offs, reaching explicit user alignment, and conducting adversarial pre-mortem audits of implementation plans before execution.

---

## 🛑 The Hard Gate

<HARD-GATE>
Do NOT write code, scaffold files, install packages, or take implementation actions until you have presented your intended design or plan audit to your human partner and received explicit approval.
The ceremony scales with task complexity; the approval gate never does.
</HARD-GATE>

---

## 🎯 When to Activate

Activate this skill whenever:
- Receiving a new feature request, component build, or behavior modification.
- Exploring ambiguous requirements or undefined technical constraints.
- Comparing multiple potential architectures or library selections.
- Performing feasibility spikes or technical ideation.
- **Reviewing a draft implementation plan (`implementation_plan.md`) before final user sign-off.**

---

## 🛤️ Three Scope Paths

Classify the request and state the classification explicitly before diving in:

### 1. Spike (Feasibility Probe)
- **Definition**: A feasibility inquiry (*"can we..."*, *"is it possible..."*, *"quick probe"*). Output is an answer/recommendation—not code to keep.
- **Process**:
  1. Explore minimal context to frame the probe.
  2. State the question and investigation plan in 2–3 sentences and get approval.
  3. Investigate as cheaply and safely as correctness allows.
  4. Report findings and recommendations; label any prototype code as throwaway.

### 2. Bounded (Scoped Existing-Code Change)
- **Definition**: A well-scoped change to code that already exists in the workspace (a new flag, a small endpoint, a one-file fix, a localized refactor).
- **Process**:
  1. Inspect existing files and conventions directly.
  2. Resolve ambiguities (one question at a time if conversing directly with the user; as a consolidated batch of 2–4 blocking questions with recommended defaults if acting as a subagent).
  3. Present a concise design (approach, files touched, testing plan).
  4. **STOP and wait for explicit user approval** before implementing.

### 3. Architectural (New Subsystems & Restructuring)
- **Definition**: New projects, greenfield modules, cross-cutting subsystems, or changes altering interfaces that other components depend on.
- **Process**:
  1. Explore workspace context, architecture, and constraints.
  2. Clarify purpose, constraints, and success metrics.
  3. Propose **2–3 distinct solution archetypes** with trade-offs.
  4. Perform a **Black Hat pre-mortem / risk check**.
  5. Present the structured design proposal and obtain explicit approval.
  6. Document as an Architectural Decision Record (ADR) or design specification before coding.

---

## 🛠️ Architectural Ideation Frameworks

### 1. The Archetype Divergence Method
When proposing solutions for Architectural tasks, present options across three contrasting archetypes:
- **Archetype A — The Pragmatic Path (Fast & Low Risk)**: Minimal boilerplate, fast time-to-value, leverages existing patterns/libraries.
- **Archetype B — The Scalable Path (Clean Architecture & Extensibility)**: Decoupled domain boundaries, high modularity, future-proof.
- **Archetype C — The Unconventional Path (High Leverage & Innovation)**: Novel paradigm, heavy automation, or lateral thinking.

### 2. Multi-Dimensional Trade-Off Matrix

| Evaluation Dimension | Priority (H/M/L) | Option A (Pragmatic) | Option B (Scalable) | Option C (Unconventional) |
| :--- | :--- | :--- | :--- | :--- |
| **Simplicity & Time-to-Ship** | High | Fast, minimal boilerplate | Slower, more interfaces | Variable |
| **Maintainability & DX** | Medium | Good for now | Exceptional long-term | Ramp-up required |
| **Performance & Scalability** | Medium | Bound by current limits | High throughput ceiling | High leverage |
| **Operational & Security Risk** | High | Low new surface area | Moderate infrastructure | Novel operational profile |

### 3. SCAMPER Framework
- **Substitute**: Can a standard library or existing service replace custom code?
- **Combine**: Can related abstractions be unified?
- **Adapt**: What proven design pattern solves this?
- **Modify/Magnify**: How does this handle a 100x increase in volume?
- **Put to another use**: Can an existing module fulfill this requirement?
- **Eliminate**: What happens if we delete this requirement entirely?
- **Reverse**: Can push be turned into pull (or vice versa)?

---

## 🛡️ Implementation Plan Review & Pre-Mortem Audit Protocol

When reviewing a draft implementation plan (`implementation_plan.md` or architectural blueprint):

1. **Ground in Code**: Inspect the actual files referenced in the plan (or delegate to `researcher`) so you do not audit assumptions in a vacuum.
2. **Pre-Mortem Inversion (Black Hat)**:
   - Ask: *"Assume this plan was executed flawlessly as written, but 6 months later production breaks or the team regrets it. Why?"*
   - Check for: tight coupling, silent data loss on saves/updates, cascading deletion gaps, race conditions/Main Thread violations, and unverified external APIs.
3. **Phase 0 Blocker Verification**:
   - Verify whether destructive bugs, breaking schema shifts, or missing prerequisite contracts are quarantined into **Phase 0** before feature work starts.
   - Ensure clear alert tags (`> [!CAUTION]`, `> [!WARNING]`) highlight severe failure vectors.
4. **Multi-Agent Fact & Risk Delegation**:
   - Unverified external libraries/APIs &rarr; delegate to **`researcher`**.
   - Untested boundary vectors, migrations, or concurrency risks &rarr; delegate to **`qa_tester`**.
5. **Deliver Audit Verdict**:
   - 🟢 **APPROVED**: Sound architecture, verified contracts, comprehensive verification, acceptable blast radius.
   - 🟡 **APPROVED WITH HARDENING**: Viable, but requires specific mitigations or test additions before execution.
   - 🔴 **BLOCKED FOR REDESIGN**: Fundamental architectural flaws or unmitigated risk of data corruption.

---

## 📋 Plan Audit Report Template

```markdown
## 🛡️ Implementation Plan Review & Pre-Mortem Audit

### 🏁 Verdict: [🟢 APPROVED / 🟡 APPROVED WITH HARDENING / 🔴 BLOCKED FOR REDESIGN]

### 1. Architectural Integrity & Smell Check
- **Strengths**: [Well-designed elements]
- **Identified Smells**: [Coupling, leaky abstractions, or missing interfaces]

### 2. Pre-Mortem & Blast Radius
- **Failure Mode**: [Exact scenario where this could fail in production]
  - *Severity*: [High / Medium / Low]
  - *Mitigation*: [Required safeguard or Phase 0 blocker]

### 3. Subagent Verifications (If Dispatched)
- **`researcher` Finding**: [Verified third-party API / package facts]
- **`qa_tester` Assessment**: [Boundary cases or missing tests]

### 4. Hardening Recommendations
1. [Concrete required adjustment to the implementation plan]
```
