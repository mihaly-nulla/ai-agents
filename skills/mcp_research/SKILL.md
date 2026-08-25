---
name: mcp_research
description: >-
  Guides primary-source technical research, Model Context Protocol (MCP) resource discovery,
  authoritative source tiering, persistent repository markdown scribing, and cited technical brief generation.
---

# Technical Research & Intelligence Skill

This skill provides structured protocols for investigating technical questions against high-trust primary sources, leveraging connected Model Context Protocol (MCP) servers, and capturing verified findings into persistent repository documentation.

---

## 📜 The Core Research Law

<RESEARCH-LAW>
Follow every claim back to the source that owns it. 
Never rely on secondary write-ups, unverified blog posts, or AI-generated summaries when primary sources (official documentation, source code, RFC specifications, first-party APIs) exist.
Every factual assertion must have a verifiable citation.
</RESEARCH-LAW>

---

## 🎯 When to Activate

Activate this skill when:
- Investigating unfamiliar libraries, APIs, protocols, or architecture patterns.
- Querying connected MCP servers for internal schemas, tickets, or codebases.
- Gathering facts, configuration flags, or migration paths to unblock implementation.
- Scribing durable technical briefs or library comparison matrices into the project repository.

---

## 📚 4-Tier Source Reliability Hierarchy

| Tier | Source Type | Usage Policy |
| :--- | :--- | :--- |
| **Tier 1 (Authoritative Primary)** | Official language/framework docs (`docs.python.org`, `pkg.go.dev`, `developer.mozilla.org`), RFCs, engine source code, connected MCP server data | **Always Prefer**. Ground all claims here. |
| **Tier 2 (High Quality)** | Official core maintainer blogs, verified release notes, changelogs | Acceptable for roadmap and recent release context. |
| **Tier 3 (Community)** | Stack Overflow (high vote count), established engineering publications | **Cross-reference required**. Verify against Tier 1 before adopting. |
| **Tier 4 (Unreliable)** | Undated tutorials, scraper sites, generic AI content farms | **Strictly Avoid**. |

---

## 🔌 MCP Discovery & Tooling Protocol

1. **Verify Tool Schemas First**:
   - Inspect the tool's JSON schema before calling to ensure parameter names, types, and pagination options match expectations.
2. **Prioritize Internal Knowledge**:
   - Query project-connected MCP servers (Git, issue trackers, databases, internal wikis) before performing web searches.
3. **Structured Attribution**:
   - Explicitly cite the specific MCP server and resource path in the findings.

---

## 🌐 Targeted Web Search Protocol

### Query Formulation Formula
`[Framework/Language] [Version] [Specific Symbol/Feature] [Action] [Context]`

| Objective | Vague Query ❌ | High-Precision Query ✅ |
| :--- | :--- | :--- |
| API Specification | `react query mutation` | `@tanstack/react-query v5 useMutation onSuccess mutateAsync TypeScript` |
| Migration Guide | `migrate to pydantic 2` | `Pydantic v1 to v2 migration guide root_validator model_validator` |
| Infrastructure | `postgres connection pool` | `PostgreSQL 16 connection pooling pgvector max_connections pg_stat_activity` |

---

## 📝 Persistent Markdown Scribing Protocol

When conducting non-trivial research, capture findings directly in a persistent Markdown document in the workspace (e.g. `docs/research/YYYY-MM-DD-<topic>.md` or `research_notes.md`):

```markdown
# Research Brief: [Descriptive Title]

**Date**: YYYY-MM-DD  
**Status**: Verified  
**Primary Sources**: [Official Docs Link, RFC Link, MCP Server]

---

## 1. Executive Summary
[1-2 sentence concise answer to the research question]

---

## 2. Verified Technical Findings
1. **[Key Fact / Mechanism]**: [Explanation with concrete details]
   - *Source*: [Official Documentation URL](https://...)
2. **[Configuration / Parameter]**: [Exact value and behavioral contract]
   - *Source*: [Source Code / MCP Resource](file:///...)

---

## 3. Concrete API Contract / Code Example
```[language]
// Working, version-accurate interface or code snippet
```

---

## 4. Dependencies & Version Constraints
| Package | Required Version | Rationale |
| :--- | :--- | :--- |
| `package-name` | `>= 2.0.0` | [Required feature] |

---

## 5. Deprecations & Breaking Changes
- 🚨 **[Deprecated Feature]**: [Legacy API to avoid and modern replacement]
- ⚠️ **[Gotcha / Edge Case]**: [Known version-specific quirk]

---

## 6. Citations & Audit Trail
1. [Primary Source Title](https://...) — Tier 1 Official
2. [MCP Server / Resource URI] — Tier 1 Internal
```
