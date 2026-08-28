# ATLAS — Product & Architectural Context for AI Agents

**A.T.L.A.S** = **Adaptive Talking Layer for Autonomous Simulated-characters**.

This document is the authoritative product, business, and architectural brief for AI coding, architecture, and research agents working across the A.T.L.A.S ecosystem.

---

## 🌌 1. Product North Star & Vision

> **"The Affective Engine that gives form, weight, and celestial meaning to human emotions—bridging mobile introspection with living games."**

A.T.L.A.S is a **C# framework (`netstandard2.1`) and multi-platform platform** for **Affective Cognitive Intelligence & Generative Social Ecosystems**. 

Unlike generic LLM prompt wrappers or superficial meditation/wellness apps, A.T.L.A.S combines:
1. **Mathematical Psychological Modeling:** OCEAN Big Five, Schwartz Basic Human Values (0–100 integers), directed affection & trust matrices ($N \times N$), episodic memory with salience/recency decay.
2. **Existential, Meaning-Driven Narrative Art:** Treating human struggles (depression, grief, isolation, burnout) with genuine artistic weight (inspired by *Celeste*, *Gris*, *Outer Wilds*, and *Hellblade*).
3. **Dual Domain Applicability:**
   - **Internal Psychology:** Affective emotion classification and procedural world generation (e.g. emotions terraforming celestial planets).
   - **External Social Psychology:** Multi-agent emergent drama, gossip propagation, and directed affection graphs.

---

## 🏛️ 2. The Unified 3-Tier Product Architecture

```mermaid
graph TD
    subgraph 1. The Deep-Tech Engine Moat
        Engine["🧠 A.T.L.A.S Engine (Genesis)<br/>• netstandard2.1 C# Core<br/>• Brain: OCEAN + Schwartz + Affection Graphs<br/>• Memory & Salience Decay<br/>• Affective Emotion Classifier & Procedural Generation"]
    end

    subgraph 2. The Flagship Narrative Masterpiece
        Game["🪐 Sorrow Is End (Desktop PC Game)<br/>• Star System: Savitar & 3 Mystery Planets<br/>• Narrative: The Lost Traveler & Temporal Loops<br/>• Climax: Confronting the Black Hole 'Sorrow' to Break the Cycle"]
    end

    subgraph 3. The Scalable Mobile Gateway
        Hub["📱 A.T.L.A.S Hub (Single iOS / Android App)<br/>• One App Store Listing & One Unified IAP Payment Rail<br/>• Launch Flagship: CHICA Introspective Cosmic Companion<br/>• Extensible World Channels for Future & 3rd-Party Games"]
    end

    Engine -->|Powers Dialogue & Generation| Game
    Engine -->|Powers Affective Classification| Hub
    Game -.->|Optional Lore & Aesthetic Synastry| Hub
```

### Invariant Architectural Laws
* **Law 1: Desktop Game Autonomy (100% Standalone):** *Sorrow Is End* is a complete narrative experience playable start-to-finish with zero mobile dependency.
* **Law 2: Mobile Product Autonomy (100% Standalone Value):** The *A.T.L.A.S Hub* delivers standalone utility and emotional reflection even if the user never owns a PC.
* **Synergy is strictly additive:** Connecting PC and Mobile provides aesthetic synastry (e.g. mobile reflection constellations appearing in the PC game's sky), never gameplay gating.

---

## 🪐 3. Flagship Game Lore: *Sorrow Is End*

* **Setting:** A lost, uncharted solar system with 3 enigmatic planets orbiting the star **Savitar**.
* **Protagonist:** An explorer navigating the cosmos through emotional resonance, guided by **CHICA** (the AI guide / emotional archivist).
* **Core Mystery:** Exploring each planet reveals fragments of a mysterious "Traveler" who was lost in this system.
* **The Revelation:** The Traveler is the protagonist's own past self, trapped in an infinite **temporal loop** caused by the gravitational time dilation of a hidden black hole named **Sorrow**.
* **The Climax & Message:** In every previous iteration, the Traveler fled from Sorrow out of fear, resetting the loop. To break the cycle of despair, the player must **turn around, face Sorrow, and integrate grief into meaning**.

---

## 📱 4. Mobile Hero Product: *A.T.L.A.S Hub & CHICA*

* **The Experience:** An introspective emotional codex and pocket cosmos.
* **The Core Loop:**
  1. **Unfiltered Introspection:** The user reflects on real-life emotions with CHICA (exhaustion, longing, grief, resolve, joy).
  2. **Affective Extraction:** A.T.L.A.S processes the reflection into emotional and psychological vectors in C#.
  3. **Celestial Terraforming:** The app crystallizes the emotion into a unique, procedural astronomical body (e.g. *a dense iron planet in perpetual winter* for heavy exhaustion that endures).
  4. **The Personal Galaxy:** Over time, the user builds a living star map representing every feeling they have survived.
* **Extensible World Channels:** Future studio games and third-party B2B titles plug directly into the Hub as downloadable channels under a single user account and payment gateway.

---

## 💼 5. Business Model & Unit Economics

### Dual Monetization Model
1. **B2C Consumer Subscription (*A.T.L.A.S Plus*):**
   * **Pricing:** R$ 19.90 / month (Brazil) | $4.99 / month (Global).
   * **Features:** Unlimited daily sessions, empathetic neural voice (TTS), permanent memory logs, monthly psychological constellation charts, and multi-world access.
2. **B2B Game Dev Licensing:**
   * **Genesis Engine SDK:** Free for indies up to $100k gross revenue.
   * **Atlas.Studio Pro:** $29/seat/month for game developers (telemetry, live affection graphs, archetype editors).
   * **Commercial Rev-Share:** 5% royalty on commercial games over $100k.

### Unit Economics (COGS per Paid User)
* **LLM Token Inference (Gemini Flash / DeepSeek V3 / Groq):** ~R$ 0.12 ($0.02 USD)
* **Neural Voice (TTS):** ~R$ 0.48 ($0.08 USD)
* **Cloud Storage & Sync (Supabase/Postgres):** ~R$ 0.18 ($0.03 USD)
* **Store Fee (15% Apple/Google Small Business):** ~R$ 2.98 ($0.75 USD)
* **Total Monthly COGS:** **R$ 3.76 ($0.88 USD)**
* **Gross Profit Margin:** **81.1% (Brazil) / 82.3% (Global)**.

---

## 🎤 6. Claro Campus Mobile Pitch Playbook

When presenting to accelerator juries, use the **3-Tier Pitch Architecture**:

1. **The Hero (What they touch on mobile):** **CHICA & A.T.L.A.S Hub** — live mobile demo showing real-time emotional introspection turning into personal celestial art.
2. **The Moat (The proprietary deep tech):** **A.T.L.A.S (Genesis Engine)** — C# mathematical psychological engine (OCEAN, Schwartz, directed affection, memory) vs. generic prompt wrappers.
3. **The Horizon (Market scale & IP):** **Sorrow Is End & B2B Studio** — proving multi-game scalability, cross-media narrative franchise, and a unified subscription hub.

### The Pitch Hook:
> *"The biggest crisis in modern digital life isn't a lack of information—it's a crisis of meaning and emotional isolation. 
> Generic chatbots give robotic advice. Masterpieces like **Celeste** and **Gris** proved that millions crave interactive art that treats human struggles with genuine weight.
> We built **A.T.L.A.S**—an Affective Cognitive Engine that gives form and meaning to human emotions, powering both mobile daily introspection and living narrative games like **Sorrow Is End**."*

---

## 🛠️ 7. Technical Repository Reference (`Genesis` Main Tree)

| Subsystem | Namespace / Directory | Key Role |
| :--- | :--- | :--- |
| **Facade Entry** | `Genesis.DesignPatterns.Facade`, `Genesis.Facades` | `AtlasFacade`, `CharacterFacade`, `AgentFacade`, `EcosystemFacade`, `ApplicationFacade` |
| **Kernel Orchestration** | `Genesis.DesignPatterns.Facade` | `AtlasKernel` (internal coordinator) |
| **Heart Subsystem** | `Genesis/Heart/` | `IdentityModule`, `PersonalityModule` (OCEAN, Schwartz, DialogueStyle), `AffectionModule` (Affection/Trust graphs) |
| **Mind Subsystem** | `Genesis/Mind/` | `MemoryModule` (Episodic turns, salience), `KnowledgeModule` (Concept docs) |
| **Speech Subsystem** | `Genesis/Speech/` | `PromptBuilder`, `ProfilePromptMarkdown`, `DialogueOrchestrator`, `ILLMProvider` |
| **C-ABI Unmanaged Interop** | `Genesis/Interop.cs` | `[UnmanagedCallersOnly(EntryPoint = "atlas_tick")]` for native C++ / Unreal / Godot embedding |
| **Dev Telemetry & Studio** | `Atlas.Studio` | .NET 10 Minimal APIs (`Endpoints/`), Photino Win32 desktop shell (`dist/Atlas.exe`), OpenAPI/Scalar (`/scalar/v1`), JSON Schema exports (`/api/schemas/brain`) |
| **Studio Frontend** | `Atlas.Studio/wwwroot/` | Zero-build Native ES Modules, Cytoscape Web Worker physics (`layout-worker.js`), Persistent Social Cross-Matrix & Timeline (`heatmap.js`), 3-Theme engine (`css/`) |
| **Automated Testing** | `Atlas.Tests` | xUnit test suite + Monte Carlo headless simulation tests (`SimulationStressTests.cs`) + Playwright visual validation |

---

## 🎨 8. Studio Curated Theme System & Strict Rules
1. **🌿 Organic Earth (Default)**: Warm parchment canvas (`#EBE5D9`), olive green sidebar (`#5E7153`), warm terracotta accents (`#E4A777`), espresso brutalist ink outlines (`#4A4036`).
2. **📟 Retro DOS Lab**: Deep navy canvas (`#1F2D47`), slate blue panels (`#455E8C`), glowing off-white/cyan monospace font, neon thermal matrices, and hexagonal graph nodes.
3. **💾 System-95 Pastel**: Warm apricot canvas (`#FDE8D0`), classic Windows 95 grey panels (`#ECE9D8`), lavender gradient title bars (`#7980C0` → `#B0A8B9`), tactile 3D outset/inset bevels, and hexagonal graph nodes.
- **CRITICAL RULE — STRICT COLOR LOCKING:** You must **NEVER** change, replace, or alter any color variables, color values, or UI theme palette hex codes without explicitly proposing it and obtaining user approval first.

---

## 🧭 Instructions for Coding & Research Agents
1. **Preserve the Psychological Modeling Pipeline:** Do not replace deterministic OCEAN/Schwartz score compositions with free-form prompt blobs.
2. **Maintain netstandard2.1 Compatibility for Genesis Core:** Genesis engine must remain lightweight, high-performance, and portable to Unity, Godot, and mobile runtimes.
3. **Respect Architectural Separation:** Keep the Core Engine (`Genesis`), Developer Tooling (`Atlas.Studio`), Desktop Game (`Sorrow Is End`), and Mobile Client (`A.T.L.A.S Hub`) cleanly modularized with zero circular dependencies.
4. **Desktop Shell & Endpoint Standards:** Studio must support both native desktop execution (`dist/Atlas.exe` via dedicated STA thread) and headless CLI execution (`--headless`), with typed endpoint route groups and OpenAPI 3.1 contracts.
5. **Zero-Build Frontend Purity:** Keep Studio frontend purely Native ESM with import maps. Never introduce Node.js, Webpack, or npm build steps.
