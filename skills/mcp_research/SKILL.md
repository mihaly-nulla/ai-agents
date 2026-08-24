---
name: mcp_research
description: >-
  Guides Model Context Protocol (MCP) resource discovery, authoritative source tiering,
  targeted web search query formulation, and structured technical brief generation.
---

# MCP Research & Intelligence Skill

This skill provides structured protocols for gathering, verifying, and synthesizing technical information from connected Model Context Protocol (MCP) servers and external authoritative documentation.

---

## 🎯 When to Activate

Activate this skill when:
- Investigating unfamiliar libraries, APIs, or protocols.
- Discovering and calling MCP tools or querying MCP resources.
- Synthesizing technical briefs or library comparison matrices for implementation agents.

---

## 🔌 MCP Discovery & Tooling Protocol

1. **Schema Verification**:
   - Always read the tool's JSON schema before invoking an MCP tool to verify argument names and types.
2. **Resource Cataloging**:
   - Query connected MCP servers for internal data (schemas, repositories, tickets) before searching the web.
3. **Structured Attribution**:
   - Always attribute findings to the specific MCP server and resource path in the output.

---

## 🌐 Authoritative Source Hierarchy & Search Targeting

### Source Reliability Tiers
1. **Tier 1 (Authoritative — Always Prefer)**: Official language/framework docs, RFCs, official source repositories.
2. **Tier 2 (High Quality)**: Maintainer blogs, verified changelogs, release notes.
3. **Tier 3 (Community — Cross-Reference Required)**: Stack Overflow (high vote count), technical publications.
4. **Tier 4 (Unreliable — Reject)**: Undated scrapers, generic AI content farms.

### Search Query Formula
`[Framework/Language] [Version] [Specific Symbol/Feature] [Action] [Context]`

| Goal | Low-Precision Query ❌ | High-Precision Query ✅ |
| :--- | :--- | :--- |
| API Docs | `react router navigate` | `React Router v6 useNavigate redirect inside useEffect TypeScript` |
| Error Fix | `python pydantic error` | `Pydantic v2 "ValidationError" custom field validator syntax` |
| Performance | `postgres index jsonb` | `PostgreSQL 16 GIN index jsonb_path_ops query performance` |

---

## 📋 Structured Technical Brief Template

```markdown
## Research Brief: [Topic]

### 🎯 Summary
[Direct, concise answer to the technical question]

### 🔍 Key Specifications
1. **[Finding 1]**: [Detail with code snippet]
2. **[Finding 2]**: [Detail]

### 📐 API Contract / Schema
```[language]
// Concrete interface, schema, or configuration
```

### 📦 Dependency Requirements
| Package | Version Range | Purpose |
| :--- | :--- | :--- |
| `package-name` | `>= 1.0.0` | [Functionality] |

### ⚠️ Caveats & Breaking Changes
- 🚨 **[Version Warning]**: [Deprecation or breaking change to avoid]

### 🔗 Authoritative Citations
- [Official Docs](https://url) — Tier 1
- [MCP Resource: server/path] — Tier 1
```
