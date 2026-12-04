# AI Agents, Skills & MCP Tooling for Antigravity

A specialized suite of engineering personas, procedural skills, and Model Context Protocol (MCP) tooling designed to elevate code quality, architectural rigor, test coverage, and tool integrations within the Google Antigravity AI ecosystem.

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
| [**`mcp_agent`**](./agents/mcp_agent/agent.md) | MCP server creation, FastMCP/TypeScript implementation, configuration management, and JSON-RPC test automation | [mcp_development_and_testing](./skills/mcp_development_and_testing/SKILL.md) |

---

## 🛠️ Procedural Skills (`skills/`)

Modular procedural playbooks loaded on-demand via Antigravity's progressive disclosure:

* [**`teach`**](./skills/teach/SKILL.md): Transforms the workspace into a stateful learning environment with `MISSION.md`, interactive HTML lessons, learning records, and printable cheat sheets.
* [**`brainstorming`**](./skills/brainstorming/SKILL.md): 3-path scope classification (Spike/Bounded/Architectural), Hard Gates against premature coding, Archetype Divergence, and Pre-Mortem analysis.
* [**`solid_and_patterns`**](./skills/solid_and_patterns/SKILL.md): Concrete SOLID smell diagnostics, pattern decision matrix ("I need to..."), and anti-pattern prevention.
* [**`qa_validation`**](./skills/qa_validation/SKILL.md): Systematic 10-category boundary testing, Arrange-Act-Assert discipline, framework idioms (pytest, Vitest, Go), and failure triage reports.
* [**`mcp_research`**](./skills/mcp_research/SKILL.md): Primary-source claim tracing ("Follow claims to source that owns it"), MCP discovery, 4-tier source hierarchy, and persistent markdown scribing.
* [**`mcp_development_and_testing`**](./skills/mcp_development_and_testing/SKILL.md): FastMCP (Python) and TypeScript templates, protocol rules, and the automated `test_mcp_server.py` test harness.
* [**`agile_orchestration`**](./skills/agile_orchestration/SKILL.md): Atomic task decomposition criteria, `BRIEFING.md` schemas, and cross-agent handoff contracts.

---

## 📋 Planning Templates & Samples (`samples/`)

Standardized design documents for multi-agent workflows:

* [**`implementation_plan_template.md`**](./samples/implementation_plan_template.md): The official reusable template for multi-phase planning, danger alerts, endpoint tables, agent orchestration matrices, and visual QA plans.
* [**`implementation_plan_sample.md`**](./samples/implementation_plan_sample.md): Real-world reference implementation plan demonstrating Phase 0 blocker resolution, split-view UI changes, and extensibility blueprints.

---

## 🚀 Setting Up on a New Machine (1-Click)

When cloning this repository to any new machine (Windows, macOS, Linux), run the installer to automatically set up all agents, skills, and configured MCP servers.

### Windows (PowerShell)

```powershell
# Standard Copy Installation:
.\install.ps1

# Or Developer Mode (creates live links so repository edits reflect instantly):
.\install.ps1 -Dev

# With custom parameters / Figma token (add -SkipUnity to skip Unity CLI & skills):
.\install.ps1 -Dev -FigmaToken "figd_your_token_here" -UnityVersion "6"
```

### Linux / macOS (Bash)

```bash
chmod +x install.sh setup_mcp.sh

# Standard Installation:
./install.sh

# Or Developer Mode:
./install.sh --dev
```

### Keeping All Machines in Sync

To pull the latest skills/agents and refresh your Antigravity environment in one step:

```powershell
# Windows
.\install.ps1 -Update

# Linux / macOS
./install.sh --update
```

---

## 🔌 Isolated MCP Architecture & Verification

The setup scripts automatically create an isolated Python virtual environment (`.venv`) inside the repository, installing `mcp<2.0.0`, `unity-api-mcp`, and `mcp-figma` without polluting your global Python environment.

To configure or verify MCP servers independently at any time:

```powershell
.\setup_mcp.ps1 -FigmaToken "figd_your_token_here"
```

This automated script:
1. Detects Python 3.10+ and provisions `.venv`.
2. Installs/updates MCP prerequisites in `.venv`.
3. Pre-downloads the Unity 6 documentation database for instant offline lookup.
4. Generates `~/.gemini/config/mcp_config.json` bound to the `.venv` Python executable.
5. Runs automated JSON-RPC verification handshakes to ensure tools pass before agent usage.
