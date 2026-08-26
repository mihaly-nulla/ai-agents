---
name: teach
description: >-
  Turn the workspace into a stateful, interactive learning environment to teach the user
  new concepts, frameworks, languages, or skills across multi-session learning journeys.
---

# Teach: Stateful Learning & Pedagogical Engine

This skill transforms the current workspace into a stateful, persistent learning environment. It guides the user from curiosity to deep mastery through interactive lessons, retrieval practice, structured reference sheets, and tracked learning records.

---

## 🎯 When to Activate

Activate this skill when:
- The user asks: *"Teach me X"*, *"Help me learn Y"*, or *"I want to master Z"*.
- The user wants a structured, multi-session curriculum rather than a one-off answer.
- Generating bite-sized interactive lessons, printable cheat sheets, or learning records.

---

## 📂 The Stateful Learning Workspace Architecture

The workspace captures the user's evolving knowledge through structured artifacts:

```
workspace/
├── MISSION.md               # The North Star: why the user is learning and success criteria
├── RESOURCES.md             # Curated high-trust primary sources & practitioner communities
├── NOTES.md                 # Scratchpad for user preferences, pacing, and working notes
├── learning-records/        # Learning Decision Records (0001-slug.md) tracking verified mastery
├── lessons/                 # Bite-sized, self-contained interactive HTML lessons (0001-slug.html)
└── reference/               # Printable cheat sheets, syntax summaries, and visual diagrams
```

---

## 💡 Core Pedagogical Philosophy

1. **Storage Strength Over Illusory Fluency**:
   - In-the-moment comprehension (*fluency*) easily creates a false sense of mastery.
   - Long-term retention (*storage strength*) requires **desirable difficulty**: retrieval practice (active recall), spaced repetition, and interleaving related concepts.
2. **Ground in Primary Resources**:
   - Populate `RESOURCES.md` with high-trust documentation, books, and specs before teaching. Avoid unverified assumptions.
3. **Manage Working Memory**:
   - Keep individual lessons tightly scoped to a single concept that can be completed in minutes.

---

## 🔄 The Multi-Session Learning Lifecycle

```mermaid
flowchart TD
    A["User Request: 'Teach me X'"] --> B["Step 1: Initialize Workspace & MISSION.md"]
    B --> C["Step 2: Curate RESOURCES.md (Primary Sources)"]
    C --> D["Step 3: Generate Interactive Lesson (lessons/0001-*.html)"]
    D --> E["Step 4: Active Practice & Retrieval Check"]
    E --> F["Step 5: Record Insight (learning-records/0001-*.md)"]
    F --> G["Step 6: Update Reference Sheet (reference/*.html)"]
    G --> H{"Mission Accomplished?"}
    H -- "No" --> D
    H -- "Yes" --> I["Celebrate Mastery & Final Review"]
```

---

## 📋 Artifact Schemas & Templates

### 1. `MISSION.md` (Workspace Root)
```markdown
# Mission: [Topic / Skill]

## 🎯 Why
[1-3 sentences. The concrete real-world goal the user is chasing. What changes in their work or projects when they have this skill?]

## 🏆 Success Looks Like
- [ ] [Specific, observable capability 1]
- [ ] [Specific, observable capability 2]

## ⚖️ Constraints
- [Time commitments, background experience, learning style preferences]

## 🚫 Out of Scope
- [Adjacent topics explicitly skipped to keep focus in the Zone of Proximal Development]
```

---

### 2. `RESOURCES.md` (Workspace Root)
```markdown
# [Topic] Curated Resources

## 📚 Knowledge (Primary Sources)
- [Official Documentation / Standard Specification](https://...)
  *Foundational reference. Use for: core syntax and API contracts.*
- [Book / Peer-Reviewed Resource](https://...)
  *In-depth theory. Use for: mental models and architecture principles.*

## 👥 Wisdom (Practitioner Communities)
- [Community Forum / Discord / Subreddit](https://...)
  *High-signal practitioner discussions. Use for: troubleshooting real-world edge cases.*
```

---

### 3. `learning-records/0001-slug.md` (Learning Records)
*Equivalent to Architecture Decision Records (ADRs) for learning.*
```markdown
# [Short Title of Concept Mastered]

**Date**: YYYY-MM-DD  
**Status**: Active  

### Core Insight
[1-3 sentences: what was learned, how it was demonstrated, and why it steers future lessons.]

### Implications
[What capabilities this unlocks or what pre-requisites are now fulfilled.]
```

---

### 4. `lessons/0001-slug.html` (Interactive Lessons)
Each lesson is a standalone, beautifully styled HTML file:
* Clean typography, readable layout, and syntax highlighting.
* Explains the core mental model in 1–2 minutes of reading.
* Includes an interactive check/exercise (e.g. interactive snippet, self-quiz, or hands-on challenge).

---

### 5. `reference/summary.html` (Printable Cheat Sheets)
* Dense, high-value quick-reference sheets summarizing syntax, common patterns, or mental model diagrams.
