# AI Agents & Skills for Antigravity

A specialized suite of engineering personas and procedural skills designed to elevate code quality, architectural rigor, and test coverage within the Google Antigravity AI ecosystem.

---

## 👥 Specialized Agents (`agents/`)

Each agent defines a focused persona, mindsets, and decision frameworks:

| Agent | Purpose | Primary Skill |
| :--- | :--- | :--- |
| [**`orchestrator`**](./agents/orchestrator/agent.md) | Multi-agent task decomposition, cross-agent handoff contracts, and deliverable synthesis | [agile_orchestration](./skills/agile_orchestration/SKILL.md) |
| [**`brainstorming`**](./agents/brainstorming/agent.md) | Architectural trade-offs, solution archetypes (Pragmatic / Scalable / Unconventional), Pre-Mortem | — |
| [**`developer`**](./agents/developer/agent.md) | Clean code implementation, SOLID principle enforcement, Refactoring Guru design patterns | [solid_and_patterns](./skills/solid_and_patterns/SKILL.md) |
| [**`qa_tester`**](./agents/qa_tester/agent.md) | 10-category boundary value analysis, AAA test design, automated test execution, failure triage | [qa_validation](./skills/qa_validation/SKILL.md) |
| [**`researcher`**](./agents/researcher/agent.md) | MCP-first intelligence gathering, 4-tier source reliability hierarchy, version-aware technical briefs | [mcp_research](./skills/mcp_research/SKILL.md) |

---

## 🛠️ Procedural Skills (`skills/`)

Modular procedural playbooks loaded on-demand via Antigravity's progressive disclosure:

* [**`solid_and_patterns`**](./skills/solid_and_patterns/SKILL.md): Concrete SOLID smell diagnostics, pattern decision matrix ("I need to..."), and anti-pattern prevention.
* [**`qa_validation`**](./skills/qa_validation/SKILL.md): Systematic 10-category boundary testing, Arrange-Act-Assert discipline, framework idioms (pytest, Vitest, Go), and failure triage reports.
* [**`mcp_research`**](./skills/mcp_research/SKILL.md): MCP tool/resource discovery protocols, high-precision search query formulation, and structured technical briefs.
* [**`agile_orchestration`**](./skills/agile_orchestration/SKILL.md): Atomic task decomposition criteria, `BRIEFING.md` schemas, and cross-agent handoff contracts.

---

## 🚀 Installation into Antigravity

This repository is formatted as a ready-to-deploy **Antigravity Plugin** (`dev-agents-plugin`).

### One-Click Installation

**Windows (PowerShell):**
```powershell
.\install.ps1
```

**Linux / macOS (Bash):**
```bash
chmod +x install.sh
./install.sh
```

### Destination Paths
* **Global Plugin**: `~/.gemini/config/plugins/dev-agents-plugin/`
* **Agent Definitions**: `~/.gemini/config/agents/`

Once installed, Antigravity automatically detects all 5 agents and 4 skills across all workspaces and CLI commands.

