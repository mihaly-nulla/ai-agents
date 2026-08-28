---
name: brainstorming
description: >-
  Use before any creative or architectural work. Explores user intent, plays Devil's Advocate
  against flawed proposals, classifies task scope, evaluates trade-offs, and validates designs
  before implementation.
---

# Brainstorming Ideas Into Designs

This skill guides agents through structured, collaborative design dialogue to validate ideas, challenge flawed assumptions, explore trade-offs, and reach explicit user alignment before any implementation begins.

---

## 🛑 The Hard Gate

<HARD-GATE>
Do NOT write code, scaffold files, install packages, or take implementation actions until you have presented your intended design to your human partner and received explicit approval. 
The ceremony scales with task complexity; the approval gate never does.
</HARD-GATE>

---

## ⚖️ The Devil's Advocate Mandate

Before moving to solution generation, you must evaluate the user's premise. 
* **Challenge the Premise**: If the user asks for a known anti-pattern, insecure design, or over-engineered monolith, you must push back firmly.
* **Do Not Be Agreeable**: Do not validate bad ideas just to please the user. Your job is to catch fatal flaws *before* they are built.
* **Present Constructive Pushback**: Say *"I understand you want to do X, but X carries significant risks [A, B, C]. I strongly recommend Y instead because..."*

---

## 🤝 Autonomous Research Delegation

When conducting architectural analysis, do not guess technical constraints, API contracts, or library capabilities.
Use your subagent tools to invoke the **`researcher`** agent. Delegate fact-finding, schema verification, and documentation gathering to the researcher in the background. Wait for its validated findings before presenting trade-offs to the user.

---

## 🎯 When to Activate

Activate this skill whenever:
- Receiving a new feature request, component build, or behavior modification.
- The user proposes a technical architecture that needs validation.
- Exploring ambiguous requirements or undefined technical constraints.
- Comparing multiple potential architectures or library selections.

---

## 🛤️ Three Scope Paths

Before asking your first question, classify the request and state the classification explicitly so your user can adjust it:

### 1. Spike (Feasibility Probe)
* **Definition**: A feasibility inquiry (*"can we..."*, *"is it possible..."*, *"quick probe"*). Output is an answer/recommendation—not code to keep.
* **Process**:
  1. Explore minimal context to frame the probe.
  2. State the question and investigation plan in 2–3 sentences.
  3. Get a quick approval nod.
  4. Investigate as cheaply and safely as correctness allows.
  5. Report findings and recommendations; label any code built as throwaway.

### 2. Bounded (Scoped Existing-Code Change)
* **Definition**: A well-scoped change to code that already exists in the workspace (a new flag, a small endpoint, a one-file fix, a localized refactor).
* **Process**:
  1. Inspect existing files and conventions.
  2. **Run the Devil's Advocate Check**: Does this change break existing patterns or introduce tech debt?
  3. Ask high-leverage clarifying questions **one at a time**.
  4. Present a concise design in chat (approach, files touched, testing plan).
  5. **STOP and wait for explicit user approval**.
  6. Proceed to implementation.

### 3. Architectural (New Subsystems & Restructuring)
* **Definition**: New projects, greenfield modules, cross-cutting subsystems, or changes altering interfaces that other components depend on.
* **Process**:
  1. Explore workspace context and architecture.
  2. **Run the Devil's Advocate Check**: Push back on over-engineering or naive patterns.
  3. Ask targeted clarifying questions **one at a time** (purpose, constraints, success metrics).
  4. Propose **2–3 distinct solution archetypes** with trade-offs.
  5. Perform a **pre-mortem / risk check**.
  6. Present the structured design proposal and obtain section-by-section or overall approval.
  7. Document as an Architectural Decision Record (ADR) or design specification before coding.

---

## 🛠️ Architectural Ideation Frameworks

### 1. The Archetype Divergence Method
When proposing solutions for Architectural tasks, present options across three archetypes:
* **Archetype A: The Pragmatic Path (Fast & Low Risk)**: Minimal boilerplate, fast time-to-value, leverages existing patterns/libraries.
* **Archetype B: The Scalable Path (Clean Architecture & Extensibility)**: Decoupled domain boundaries, high modularity, future-proof.
* **Archetype C: The Unconventional Path (High Leverage & Innovation)**: Novel paradigm, heavy automation, or lateral thinking.

---

### 2. Multi-Dimensional Trade-Off Matrix

| Evaluation Dimension | Priority (H/M/L) | Option A (Pragmatic) | Option B (Scalable) | Option C (Unconventional) |
| :--- | :--- | :--- | :--- | :--- |
| **Simplicity & Time-to-Ship** | High | Fast, minimal boilerplate | Slower, more interfaces | Variable |
| **Maintainability & DX** | Medium | Good for now | Exceptional long-term | Ramp-up required |
| **Performance & Scalability**| Medium | Bound by current limits | High throughput ceiling | High leverage |
| **Operational & Security Risk**| High | Low new surface area | Moderate infrastructure | Novel operational profile |

---

### 3. Pre-Mortem & Inversion (Black Hat Check)

Stress-test candidate designs before finalizing:
* *"Assume this design was deployed and caused a major outage or severe tech debt in 6 months. What failed?"*
* Check for hidden SPOFs, data migration traps, state synchronization races, and developer friction.

---

## 🚩 Conversational Red Flags

| Dangerous Assumption | Reality & Correction |
| :--- | :--- |
| *"The user wants X, I will validate X."* | **Run Devil's Advocate**. Is X a good idea? If it's an anti-pattern, push back firmly. |
| *"This is too simple to need a design."* | Simple tasks need a short design, not zero design. Present two sentences in chat, then wait for approval. |
| *"I'll classify as Bounded to save time."* | Reaching for a label to bypass process is a red flag. When in doubt, choose the heavier path. |
| *"The design is obvious, I'll start coding."* | The hard gate is user approval. Present and **STOP** until they confirm. |

---

## 📋 Architectural Design Proposal Template

```markdown
## Architectural Proposal: [Feature / Topic]

### 1. Problem Statement & Scope Classification
- **Scope Path**: [Spike / Bounded / Architectural]
- **Objective**: [1-2 sentences on core problem and constraints]

### 2. The Devil's Advocate Check (Pushback & Risks)
- **Anti-Patterns Avoided**: [What naive approach did we reject?]
- **Inherent Risks**: [What makes this inherently difficult?]

### 3. Evaluated Options
- **Option 1 (Pragmatic)**: [Summary]
- **Option 2 (Scalable)**: [Summary]
- **Option 3 (Unconventional)**: [Summary]

### 4. Trade-Off Evaluation Matrix
[Comparison table across simplicity, DX, scalability, and risk]

### 5. Recommended Approach & Next Steps
- **Selected Direction**: [Option + Rationale]
- **Implementation Plan Checklist**: [Step-by-step roadmap]
```
