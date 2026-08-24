---
name: mcp_research
description: >-
  Guides the Researcher agent on discovering and utilizing MCP servers, constructing effective
  web search queries, cross-referencing sources, and synthesizing actionable technical briefs.
  Activate when gathering external information for the development team.
---

# MCP Research Skill

This skill is the Researcher agent's investigative playbook. It provides structured protocols for MCP server discovery, web research targeting, source verification, and output formatting to ensure every research deliverable is accurate, actionable, and properly sourced.

---

## 🎯 When to Activate

Use this skill when:
- Querying MCP servers for project-specific data (issues, docs, schemas).
- Searching for external API documentation, library comparisons, or configuration guides.
- Cross-referencing information from multiple sources to verify accuracy.
- Synthesizing findings into technical briefs for the Developer or Orchestrator.

---

## 🔌 MCP Server Discovery & Usage

### Discovery Protocol
1. **Check Project Configuration**:
   - Look for `mcp_config.json`, `.mcp/`, `mcp/` directories in the workspace or global config.
   - Use `find_by_name` with pattern `*mcp*` to locate configuration files.
2. **List Available Resources**:
   - Call `list_resources` on each known server name to understand its data catalog.
3. **Read Tool Schemas**:
   - Before calling any MCP tool, read its schema file at `mcp/<serverName>/<toolName>.json` to understand required and optional arguments.

### Querying Best Practices
| Do | Don't |
| :--- | :--- |
| Read the schema file before calling a tool | Guess at parameter names or types |
| Use targeted, specific queries | Send broad "get everything" requests |
| Check for pagination in large result sets | Assume all data is returned in one call |
| Note the server and resource in your citations | Deliver MCP data without source attribution |

### MCP Subject Mapping
| If the question is about... | Check this MCP server type |
| :--- | :--- |
| Code issues, PRs, reviews | GitHub / GitLab MCP |
| Internal documentation, wikis | Notion / Confluence MCP |
| Task requirements, sprint context | Jira / Linear MCP |
| Hardware specs, SDK docs | Domain-specific MCP (e.g., Silicon Labs) |
| Data schemas, table metadata | Database / Data catalog MCP |

---

## 🌐 Web Research Protocol

### Search Query Construction Guide
Effective queries are the difference between finding the answer in 1 search vs. 10.

**Formula**: `[Language/Framework] [Version] [Specific Feature] [Action] [Context]`

| Scenario | Bad Query ❌ | Good Query ✅ |
| :--- | :--- | :--- |
| Find API docs | `react redirect` | `Next.js 14 App Router middleware redirect configuration` |
| Library comparison | `best orm` | `Python async ORM comparison SQLAlchemy 2.0 vs Tortoise vs Prisma 2024` |
| Error resolution | `typescript error` | `TypeScript 5.4 "Cannot find module" when using path aliases tsconfig` |
| Config reference | `docker compose` | `docker compose v2 healthcheck syntax with depends_on condition` |

### Source Prioritization Hierarchy
1. **Tier 1 — Authoritative** (always prefer):
   - Official documentation sites (docs.python.org, developer.mozilla.org, pkg.go.dev)
   - RFCs and specification documents
   - Source code repositories (GitHub/GitLab)
2. **Tier 2 — High Quality** (reliable but verify):
   - Official blog posts from project maintainers
   - Conference talks / release notes
   - Established tech publications (InfoQ, The New Stack)
3. **Tier 3 — Community** (use cautiously):
   - Stack Overflow (check vote count, date, and accepted status)
   - Dev.to / Medium articles (verify against Tier 1)
   - Tutorial sites (may be outdated or simplified)
4. **Tier 4 — Avoid**:
   - AI-generated content farms
   - Undated articles with no author attribution
   - Paywalled sites you can't read

### Domain Targeting
Use the `domain` parameter in `search_web` for precision:

| Topic | Target Domain |
| :--- | :--- |
| Python stdlib | `docs.python.org` |
| Web APIs / HTML / CSS | `developer.mozilla.org` |
| Go packages | `pkg.go.dev` |
| Node.js | `nodejs.org` |
| TypeScript | `typescriptlang.org` |
| Rust | `doc.rust-lang.org` |
| PostgreSQL | `postgresql.org` |
| AWS | `docs.aws.amazon.com` |
| GCP | `cloud.google.com` |

---

## ✅ Cross-Referencing & Verification

### When to Cross-Reference
- **Always** when the sole source is Tier 3 (community).
- **Always** when the information seems surprising or contradicts your prior knowledge.
- **Always** when the source is older than 2 years for fast-moving ecosystems (JS/TS, Python, Rust, Go).

### Verification Checklist
1. **Recency**: Is this information current for the target version? Check the publication date and the version mentioned.
2. **Consistency**: Does a second independent source confirm the same API contract / behavior?
3. **Deprecation**: Has this API, function, or pattern been deprecated in a newer version? Check the official changelog.
4. **Breaking Changes**: If the user is on version X and the docs are for version Y, are there breaking changes between them?

### Handling Contradictions
When two sources disagree:
- Note both sources with their publication dates and versions.
- State which one you recommend and why (prefer the more authoritative, more recent source).
- Flag the contradiction to the Orchestrator/Developer so they can verify empirically if needed.

---

## 📋 Output Format Templates

### Technical Brief (Default)
```markdown
## Research Brief: [Topic]

### Summary
[1-2 sentence answer — the TL;DR]

### Key Findings
1. **[Finding]**: [Detail with code snippet if applicable]
2. **[Finding]**: [Detail]

### API Contract
```[language]
// Endpoint, type definitions, or configuration schema
```

### Dependencies
| Package | Version | Purpose |
| :--- | :--- | :--- |
| `package-name` | `^1.2.0` | [What it provides] |

### Caveats & Gotchas
- ⚠️ [Version-specific issue or deprecation]
- ⚠️ [Known bug or workaround needed]

### Sources
1. [Source Title](https://url) — Tier 1 (Official docs)
2. [MCP: server/resource] — Tier 1 (Internal)
```

### Library Comparison
```markdown
## Comparison: [Library A vs Library B vs Library C]

| Criteria | Library A | Library B | Library C |
| :--- | :--- | :--- | :--- |
| **License** | MIT | Apache 2.0 | GPL-3.0 |
| **Bundle Size** | 12kb | 45kb | 8kb |
| **TypeScript** | Native | @types | None |
| **Last Release** | 2 weeks ago | 6 months ago | 1 year ago |
| **GitHub Stars** | 15k | 8k | 3k |
| **Active Maintainers** | 5 | 2 | 1 |

### Recommendation
[Library A] for [reason], unless [constraint], in which case [Library B].
```
