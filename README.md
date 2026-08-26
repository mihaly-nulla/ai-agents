# AI Agents & Skills for Antigravity

A specialized suite of engineering personas and procedural skills designed to elevate code quality, architectural rigor, test coverage, and continuous learning within the Google Antigravity AI ecosystem.

---

## 👥 Specialized Agents (`agents/`)

Each agent defines a focused persona, mindsets, and decision frameworks:

| Agent | Purpose | Primary Skill |
| :--- | :--- | :--- |
| [**`orchestrator`**](./agents/orchestrator/agent.md) | Multi-agent task decomposition, cross-agent handoff contracts, and deliverable synthesis | [agile_orchestration](./skills/agile_orchestration/SKILL.md) |
| [**`brainstorming`**](./agents/brainstorming/agent.md) | Architectural trade-offs, solution archetypes (Pragmatic / Scalable / Unconventional), Pre-Mortem, `<HARD-GATE>` | [brainstorming](./skills/brainstorming/SKILL.md) |
| [**`developer`**](./agents/developer/agent.md) | Clean code implementation, SOLID principle enforcement, Refactoring Guru design patterns | [solid_and_patterns](./skills/solid_and_patterns/SKILL.md) |
| [**`qa_tester`**](./agents/qa_tester/agent.md) | 10-category boundary value analysis, AAA test design, automated test execution, failure triage | [qa_validation](./skills/qa_validation/SKILL.md) |
| [**`researcher`**](./agents/researcher/agent.md) | Primary-source claim tracing, MCP-first intelligence, 4-tier reliability hierarchy, persistent markdown scribing | [mcp_research](./skills/mcp_research/SKILL.md) |

---

## 🛠️ Procedural Skills (`skills/`)

Modular procedural playbooks loaded on-demand via Antigravity's progressive disclosure:

* [**`teach`**](./skills/teach/SKILL.md): Transforms the workspace into a stateful learning environment with `MISSION.md`, interactive HTML lessons, learning records, and printable cheat sheets.
* [**`brainstorming`**](./skills/brainstorming/SKILL.md): 3-path scope classification (Spike/Bounded/Architectural), Hard Gates against premature coding, Archetype Divergence, and Pre-Mortem analysis.
* [**`solid_and_patterns`**](./skills/solid_and_patterns/SKILL.md): Concrete SOLID smell diagnostics, pattern decision matrix ("I need to..."), and anti-pattern prevention.
* [**`qa_validation`**](./skills/qa_validation/SKILL.md): Systematic 10-category boundary testing, Arrange-Act-Assert discipline, framework idioms (pytest, Vitest, Go), and failure triage reports.
* [**`mcp_research`**](./skills/mcp_research/SKILL.md): Primary-source claim tracing ("Follow claims to source that owns it"), MCP discovery, 4-tier source hierarchy, and persistent markdown scribing.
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

Once installed, Antigravity automatically detects all 5 agents and 6 skills across all workspaces and CLI commands.
