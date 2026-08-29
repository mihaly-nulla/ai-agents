# Plan: Universe Artifacts Full Editability & Extensibility

Make Characters, Environments, and Races fully editable after creation in Atlas Studio, and lay down the architectural hooks for future animations and command-pattern extensibility.

---

## User Decisions & Confirmed Architecture

1. **`CharacterFactory.RemoveNPC()`**: Approved to add in Genesis core library.
2. **`IFileStorage.Delete()`**: Approved to add in Genesis core library across `DiskFileStorage` and `InMemoryStorage`.
3. **Approach Selected**: **Option A (Pragmatic Mutation)** approved. A detailed specification for the future **Animation & Command Wrapper** (Phase 4) is outlined below so it can be seamlessly planned and implemented later.

> [!CAUTION]
> **Phase 0 Blocker — Destructive Character Save**: The current `POST /api/characters/{id}` endpoint silently **destroys** all Relationships, Memory, Knowledge, Schwartz values, and SocialStanding every time a character is "saved". It rebuilds the Brain from scratch instead of mutating the existing one. **This will be fixed first in Phase 0.**

> [!WARNING]
> **Phase 0 Blocker — Universe Catalog Desync**: When Environments or Races are created in Studio, they are stored in `StudioState` but **never registered** in the Genesis runtime factories (`EnvironmentFactory` / `RaceFactory`). Characters referencing those IDs get null lookups at runtime. **This will also be fixed in Phase 0.**

---

## Proposed Changes — 4 Phases (+ Future Wrapper Blueprint)

---

### Phase 0: "Stop the Bleeding" — Critical Bug Fixes & Genesis Core (Backend Only)

**Goal**: Fix data-destroying bugs and fill domain-layer gaps before any editing UI work.

#### [MODIFY] [CharacterFactory.cs](file:///c:/C%23/General/A.T.L.A.S/Genesis/Factory/NPCs/CreationModule/systems/CharacterFactory.cs)
- **Add `RemoveNPC(string npcId)`**: `_allNpcBrains.RemoveAll(b => b.GetNPCID() == npcId);`

#### [MODIFY] [IFileStorage.cs](file:///c:/C%23/General/A.T.L.A.S/Genesis/Factory/Tools/IFileStorage.cs)
- **Add `Delete(int type, string fileName)`** method to the storage interface.

#### [MODIFY] [DiskFileStorage.cs](file:///c:/C%23/General/A.T.L.A.S/Genesis/Factory/Tools/DiskFileStorage.cs)
- **Implement `Delete`**: Path resolution, sanitization, and `File.Delete(path)` with directory boundary protection.

#### [MODIFY] [InMemoryStorage (if present / mocked in tests)]
- **Implement `Delete`**: Remove entry from in-memory dictionary.

#### [MODIFY] [Program.cs](file:///c:/C%23/General/A.T.L.A.S/Atlas.Studio/Program.cs)
- **Fix destructive character save**: In `POST /api/characters/{id}`, replace `Characters.Create(id)` with `Characters.Get(id)`. If handle exists, mutate `handle.Brain.NpcIdentity`, `handle.Brain.NpcPersonality`, etc. directly. Only fall back to `Create` for genuinely new characters.
- **Fix universe catalog desync**: In `POST /api/universe/environments`, also call `studio.Runtime.Universe.CreateEnvironment(id)...Build()` to register in `EnvironmentFactory`. Same for `POST /api/universe/races`.

---

### Phase 1: "Characters Full CRUD" — Backend + Frontend

**Goal**: Complete character editing (identity, full personality, dialogue style, relationships) and deletion.

#### Backend — [MODIFY] [Program.cs](file:///c:/C%23/General/A.T.L.A.S/Atlas.Studio/Program.cs)

New endpoints:

| Route | Method | Action |
|---|---|---|
| `PUT /api/characters/{id}` | `PUT` | Partial update via Brain mutation (identity, OCEAN, SCHWARTZ, dialogue style) |
| `DELETE /api/characters/{id}` | `DELETE` | Remove from CharacterFactory, SocialEcosystem membership, cascade-clean relationship edges, delete from storage |
| `GET /api/characters/{id}/relationships` | `GET` | List all directed relationships for a character |
| `POST /api/characters/{id}/relationships` | `POST` | Add or update a relationship (targetId, affection, trust, traits) |
| `DELETE /api/characters/{id}/relationships/{targetId}` | `DELETE` | Remove a specific directed relationship |

The `PUT` endpoint will:
1. Resolve `CharacterHandle` via `Characters.Get(id)`
2. Mutate `handle.Brain.NpcIdentity` fields (Name, Role, Bio, RaceID, EnvironmentID)
3. Mutate `handle.Brain.NpcPersonality` OCEAN values via setters
4. Mutate `handle.Brain.NpcPersonality` SCHWARTZ values via `Set*()` methods
5. Mutate `handle.Brain.NpcPersonality` DialogueStyle (Tone, Formality, Vocabulary)
6. Save to storage if persistent
7. **Never** rebuild the Brain from scratch

#### Frontend — [MODIFY] [characters.html](file:///c:/C%23/General/A.T.L.A.S/Atlas.Studio/wwwroot/screens/characters.html)

Convert the right-pane inspector into a **tabbed layout** with 3 tabs:

* **Tab 1 — Identity**:
  * Editable text inputs: Name, Role, Biography (textarea)
  * Dropdowns: Race (populated from races list), Origin Environment (populated from environments list)
* **Tab 2 — Personality**:
  * **OCEAN** sliders (existing, 5 traits, 0–100)
  * **SCHWARTZ** sliders (new, 10 values: SelfDirection, Stimulation, Hedonism, Achievement, Power, Security, Conformity, Tradition, Benevolence, Universalism, all 0–100)
  * **Dialogue Style** inputs: Tone (text), Formality (slider 0–10), Vocabulary (text)
* **Tab 3 — Relationships**:
  * List of existing directed relationships showing: target name/avatar, affection score, trust score, friendship level, traits
  * "Add Relationship" button → inline form with target character dropdown, affection/trust sliders, traits input
  * Edit/Delete buttons on each relationship row
* **Bottom action bar**:
  * 💾 **Save Changes** button (calls `PUT /api/characters/{id}`)
  * 🗑️ **Delete Character** button (with confirmation dialog, calls `DELETE /api/characters/{id}`)

#### Frontend — [MODIFY] [store.js](file:///c:/C%23/General/A.T.L.A.S/Atlas.Studio/wwwroot/js/store.js)
- Add `activeTab: 'identity'` to characters store
- Add `updateIdentity()` and `updatePersonality()` methods
- Add `saveSelected()` refactor — unified save sending complete state
- Add `deleteCharacter(id)` method with confirmation
- Add `relationships: []` to selected character state and relationship CRUD handlers

#### Frontend — [MODIFY] [styles.css](file:///c:/C%23/General/A.T.L.A.S/Atlas.Studio/wwwroot/css/styles.css)
- Add tab navigation styles (`.inspector-tabs`, `.tab-btn`, `.tab-btn.active`) using the Organic Earth palette
- Tab active state: `--bg-card-warm` (`#E4A777`) bottom border accent
- Relationship row card styles with terracotta accents

---

### Phase 2: "Environments Full CRUD" — Backend + Frontend

**Goal**: Environment editing, deletion, and sub-location management.

#### Backend — [MODIFY] [Program.cs](file:///c:/C%23/General/A.T.L.A.S/Atlas.Studio/Program.cs)

New endpoints:

| Route | Method | Action |
|---|---|---|
| `PUT /api/universe/environments/{id}` | `PUT` | Update environment fields via entity mutation (remove-then-add in factory) |
| `DELETE /api/universe/environments/{id}` | `DELETE` | Remove from EnvironmentFactory, StudioState, and storage |
| `POST /api/universe/environments/{id}/locations` | `POST` | Add a sub-location to the environment |
| `PUT /api/universe/environments/{id}/locations/{locId}` | `PUT` | Update a sub-location |
| `DELETE /api/universe/environments/{id}/locations/{locId}` | `DELETE` | Remove a sub-location |

#### Frontend — [MODIFY] [environments.html](file:///c:/C%23/General/A.T.L.A.S/Atlas.Studio/wwwroot/screens/environments.html)
- Convert from card-grid-only to **split-view** (matching Characters pattern):
  - **Left pane**: Scrollable card list of environments (click to select)
  - **Right pane — Inspector**: Editable fields (Name, Type/Biome, Sensory Description, Characteristics as tag chips, Historical Context textarea)
  - **Sub-Locations section**: Expandable accordion list within the inspector
    - Each location shows: Name, Type, Description, Key Features
    - Add/Edit/Delete buttons for each location
    - "Add Location" button opens an inline form
  - 💾 Save / 🗑️ Delete buttons in the action bar

#### Frontend — [MODIFY] [store.js](file:///c:/C%23/General/A.T.L.A.S/Atlas.Studio/wwwroot/js/store.js)
- Add `selectedId`, `selected` (deep clone) to environments store
- Add `selectEnvironment(id)`, `saveSelected()`, `deleteEnvironment(id)`
- Add sub-location CRUD methods (`addLocation`, `updateLocation`, `deleteLocation`)

---

### Phase 3: "Races Full CRUD" — Backend + Frontend

**Goal**: Race editing and deletion.

#### Backend — [MODIFY] [Program.cs](file:///c:/C%23/General/A.T.L.A.S/Atlas.Studio/Program.cs)

New endpoints:

| Route | Method | Action |
|---|---|---|
| `PUT /api/universe/races/{id}` | `PUT` | Update race fields via entity mutation (remove-then-add) |
| `DELETE /api/universe/races/{id}` | `DELETE` | Remove from RaceFactory, StudioState, and storage. Warn if characters reference this race. |

#### Frontend — [MODIFY] [races.html](file:///c:/C%23/General/A.T.L.A.S/Atlas.Studio/wwwroot/screens/races.html)
- Convert from card-grid-only to **split-view**:
  - **Left pane**: Scrollable card list of races (click to select)
  - **Right pane — Inspector**: Editable fields (Name, Appearance, Lore, Cultural Values, Social Behavior, Abilities)
  - 💾 Save / 🗑️ Delete buttons (delete shows warning if characters use this race)

#### Frontend — [MODIFY] [store.js](file:///c:/C%23/General/A.T.L.A.S/Atlas.Studio/wwwroot/js/store.js)
- Add `selectedId`, `selected` to races store
- Add `selectRace(id)`, `saveSelected()`, `deleteRace(id)`

---

## 🏛️ Future Planning Phase: Extensibility & Animation Wrapper Architecture

As requested, here is the blueprint for how the mutation layer will be wrapped in a subsequent phase to easily support animations, UI state transitions, and undo/redo capabilities without refactoring the core models:

```mermaid
flowchart TD
    subgraph UI_Layer ["Studio UI (Alpine.js)"]
        UIForm[User Form Edit] --> UIEvent[Alpine Event Bus / Store Dispatch]
        UIEvent --> CSSAnim[CSS Transitions & Pulsing Feedback]
    end

    subgraph API_Wrapper ["Studio Backend Wrapper Layer (Phase 4)"]
        UIEvent --> APIReq[REST PUT / PATCH]
        APIReq --> MutationDispatcher[Command / Mutation Dispatcher]
        MutationDispatcher --> AuditLog[State Delta History (Undo/Redo)]
        MutationDispatcher --> SSEBroadcaster[Telemetry SSE Stream]
    end

    subgraph Domain_Core ["Genesis Domain Core (Direct Mutation)"]
        MutationDispatcher --> EntityMutation[Direct POCO Setter: Brain / Environment / Race]
    end

    subgraph External_Consumers ["Live Visualizers & Game Engines"]
        SSEBroadcaster --> VisGraph[Live D3 / Vis.js Pulse Animation]
        SSEBroadcaster --> GameEngine[Unity / Unreal / Godot Live Sync]
    end
```

### Key Wrapper Components:
1. **Frontend Mutation Event Bus (`store.dispatch`)**:
   - Instead of raw asynchronous `fetch()`, operations emit lifecycle events: `entity:updating`, `entity:updated`, `entity:failed`.
   - Allows CSS keyframe animations (e.g., green pulse on save, subtle shake on validation error, smooth collapse on delete).
2. **Backend Mutation Dispatcher (`IEntityCommand`)**:
   - An interceptor layer in `Program.cs` that captures `{ EntityType, EntityId, Field, OldValue, NewValue, Timestamp }`.
   - Feeds into an in-memory ring buffer for **Undo/Redo** support.
3. **Telemetry & Visual Graph Pulse**:
   - When relationship scores or identity fields mutate, the dispatcher triggers `TelemetryBroadcaster.BroadcastAsync()`.
   - The D3/Vis.js graph and Studio heatmaps intercept these events to animate edge thickness / color changes in real time.

---

## Agent Orchestration

| Phase | Agent | Responsibility |
|---|---|---|
| **Phase 0** | `developer` | Fix destructive save, catalog desync, add `RemoveNPC`, `IFileStorage.Delete` |
| **Phase 0** | `qa_tester` | Run `dotnet test` to verify no regressions. Verify save preserves relationships. |
| **Phase 1** | `developer` | Character PUT/DELETE endpoints, relationship endpoints, tabbed inspector UI, SCHWARTZ sliders, relationship management UI |
| **Phase 1** | `qa_tester` | Screenshot validation of tabbed inspector. Test CRUD operations via curl/browser. Run `dotnet test`. |
| **Phase 2** | `developer` | Environment PUT/DELETE endpoints, sub-location CRUD, split-view environments UI |
| **Phase 2** | `qa_tester` | Screenshot validation of environment split-view. Test sub-location CRUD. |
| **Phase 3** | `developer` | Race PUT/DELETE endpoints, split-view races UI |
| **Phase 3** | `qa_tester` | Screenshot validation. Full regression pass across all screens. |

---

## Verification Plan

### Automated Tests
```powershell
dotnet test Atlas.Tests/Atlas.Tests.csproj
```
All existing tests must pass cleanly after each phase.

### Manual / Visual QA Verification
- Screenshot validation using `python scripts/take_screenshot.py` via the `gui-screenshot-validation` skill
- Verify Organic Earth theme consistency on all new UI tabs, inputs, and sliders
- Verify save operations preserve existing memory, relationships, and knowledge
- Verify cascade deletion cleans up graph edges and persistent files
