# AI Agents & Skills for Antigravity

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

* [**`brainstorming`**](./skills/brainstorming/SKILL.md): 3-path scope classification (Spike/Bounded/Architectural), Hard Gates against premature coding, Archetype Divergence, and Pre-Mortem analysis.
* [**`solid_and_patterns`**](./skills/solid_and_patterns/SKILL.md): Concrete SOLID smell diagnostics, pattern decision matrix ("I need to..."), and anti-pattern prevention.
* [**`qa_validation`**](./skills/qa_validation/SKILL.md): Systematic 10-category boundary testing, Arrange-Act-Assert discipline, framework idioms (pytest, Vitest, Go), and failure triage reports.
* [**`mcp_research`**](./skills/mcp_research/SKILL.md): Primary-source claim tracing ("Follow claims to source that owns it"), MCP discovery, 4-tier source hierarchy, and persistent markdown scribing.
* [**`mcp_development_and_testing`**](./skills/mcp_development_and_testing/SKILL.md): FastMCP (Python) and TypeScript templates, protocol rules, and the automated `test_mcp_server.py` test harness.
* [**`agile_orchestration`**](./skills/agile_orchestration/SKILL.md): Atomic task decomposition criteria, `BRIEFING.md` schemas, and cross-agent handoff contracts.

---

## 🚀 Setting Up on a New Machine (1-Click)

When cloning this repository to a new computer, run the installer to automatically set up all agents, skills, and configured MCP servers (Unity API, Figma, etc.).

### Windows (PowerShell)

```powershell
# Optional: Set your Figma token before running (or pass as parameter)
$env:FIGMA_ACCESS_TOKEN = "figd_your_token_here"

.\install.ps1
```

Or pass parameters directly:
```powershell
.\install.ps1 -FigmaToken "figd_your_token_here" -UnityVersion "6"
```

### Linux / macOS (Bash)

```bash
export FIGMA_ACCESS_TOKEN="figd_your_token_here"
chmod +x install.sh
./install.sh
```

---

## 🔌 Standalone MCP Setup & Verification

To configure or verify MCP servers independently at any time:

```powershell
.\setup_mcp.ps1 -FigmaToken "figd_your_token_here"
```

This automated script will:
1. Detect Python 3.10+ on the system.
2. Install/update required dependencies (`mcp<2.0.0`, `unity-api-mcp`, `mcp-figma`).
3. Pre-download the Unity 6 documentation database (`~/.unity-api-mcp/unity_docs_6.db`) for instant offline lookup.
4. Merge/write `~/.gemini/config/mcp_config.json` with the local Python environment.
5. Run the automated MCP verification test suite to ensure all handshakes and tools pass.
