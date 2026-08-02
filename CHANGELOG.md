# Changelog

## v2.1.0 — The Automation Release (2026-08-02)

> "I taught my second brain to run itself." Minor, **additive, drop-in** — no vault migration, same 6 skills / 8 agents.

### New — Automation layer

- **Cadence engine** — `.claude/scripts/cadence-scan.sh` surfaces recurring Initiatives whose `planned <= today`; `cadence-roll.sh` advances `planned` by one `recurrence` interval on iteration completion (honors optional `nth_weekday: "N WD"` snap-to-weekday). Pure local bash, no network, no cron.
- **New frontmatter fields** — `auto_scaffold` (auto-open the next iteration on completion) and `nth_weekday` added to Project Template + Frontmatter Standards.
- **Cadence wiring** — `/start-my-day` gains an inline cadence scan (`### ⏱️ Cadences Due` brief section); `/close-my-day` gains an evening cadence nudge + a Phase 6 roll/auto-scaffold step. Inline-gather only — no prep-script or cron dependency.
- **Habit system** — `Habit Template` standard (file-per-habit schema + `phase_65` daily check-in spec) + a worked Example-Area habit. `/close-my-day` Phase 6.5 upgraded from stub to a full loop (number/event capture, ramp-up-clamped streak walk-back, miss flags). Daily-note template gains `steps` + `weight_kg` fields.
- **Native statusline** — a 5-row live HUD (`smriti-statusline.sh` + `statusline-cache.sh`) surfacing per-area project counts (auto-derived from your `01 - PROJECTS/` folders), today's Quests/Bounties, inbox size, weekly Mon–Sun rollup, model + context bar. Configurable location; the whole HUD — including the weekly row — is computed from your daily notes + project files, so it needs **no Todoist**. Wire via `~/.claude/settings.json` — see `SETUP.md` Step 7.5.

### Docs

- `.claude/scripts/README.md` — per-script reference, setup, path/config assumptions.
- L1 static cache documents the static-tier vs live runtime-cache split.
- `SETUP.md` Step 7.5 — user-global statusLine wiring.

### Notes

- **No crons / LaunchAgents.** All scripts are skill-invoked or standalone; nothing runs in the background.
- **No new skills or agents.** Same surface as v2.0.
- All scripts self-locate the vault (`../..`), carry no hardcoded paths / area names / Todoist IDs.

## v2.0.0 — Architecture + Project Structure + Area Playbook (2026-06-01)

> "Three structural revamps — skills + agents architecture, per-area Project structure, canonical Area Playbook."

### Breaking changes

- **Skill surface reshaped:** 13 v1.0 skills → **6 v2.0 skills**. Seven skills converted to agents; one dropped pending paired infra. Existing skill commands `/capture`, `/connect`, `/extract`, `/promote`, `/weekly-review`, `/task-sync`, `/siddhi-session` no longer resolve as user-facing skills — work moved to agents (or deferred).
- **Vault layout migration:** Per-area Project folders (`01 - PROJECTS/{Area}/`) replace flat `01 - PROJECTS/`. Companion `Initiatives.md` files retired — every Initiative is now a Project file per [[Initiative Index Standard]].
- **Project frontmatter locked:** 18-field schema (was 19 in late-v1; `category` field dropped). Sprint Board lanes now per-task in Todoist labels, not per-Initiative.
- **Tag taxonomy:** closed set documented in [[Tag Taxonomy]]; no freeform tags. Old tags migrated per the Retired Tags pattern.

### New — Skills + Agents architecture

**6 user-facing skills** (in `.claude/skills/`):
- `/start-my-day` — Morning brief, daily note, task planning
- `/close-my-day` — Evening review, harvest, plan tomorrow
- `/checkpoint` — Session-state persistence across terminal closes
- `/braindump` — Raw thought → structured note + action items
- `/triage` — Inbox routing to IPARAG folders (dispatches Inbox Triage agent)
- `/consolidate` — Monthly knowledge synthesis

**8 agents** (in `.claude/agents/`) dispatched by skills:
- SARATHI · Galaxy Extractor · Knowledge Promoter · Auto-Link · Weekly Review · Inbox Triage · Task Sync · Librarian

### New — Project Structure

- **Project Template v3.1** — Epic / Task / Sub Task hierarchy · MetaBind Quick Edit · `complexity: simple|full` flag · canonical body shapes
- **Per-area folders** — `01 - PROJECTS/{Your-Area}/{NNN}-{slug}.md` (e.g., `Example-Area`, `Work`, `Learning`)
- **Example Project** — worked example at `01 - PROJECTS/Example-Area/001-example-project.md`

### New — Area Playbook

- Canonical sections: Mission · Principles · Operating Rhythm · Initiative Index (Dataview) · Library · Signal Log · Cross-cuts
- **Example Playbook** at `02 - AREAS/Example-Area/Example-Area Playbook.md`
- Optional `Active Practices` section pattern with capacity rule

### New — Standards (8 canonical docs)

Under `02 - AREAS/SADHANA/Standards/`:

- Project Template (v3.1)
- Initiative Index Standard
- Frontmatter Standards (5-field minimum)
- Tag Taxonomy (closed set)
- Theme Guide (**opt-in**)
- Skill Authoring Standard (size cap · pre-add gate · sub-agent patterns)
- Permissions Standard (3-question pre-add gate · anti-patterns · known harness limits)
- Model Routing Standard (Haiku / Sonnet / Opus by task class)

### Infrastructure

- **L1 Cache** template at `.claude/cache/L1-static.md` — pre-assembled static context (tags, frontmatter, IDs)
- **Sync Rules v2.0** at `02 - AREAS/SADHANA/Todoist Sync Rules.md` — placeholder Sprint Board ID
- **Setup walks v1.0→v2.0 migration** alongside fresh install (see `SETUP.md`)

### Sanitization

Per-release sanitization checklist run before tag. Zero personal references (employer / family / health metrics / personal IDs / absolute paths / real Todoist IDs).

---

## v1.0.0 — SMRITI Foundation (2026-04-25)

> "AI-powered second brain in 30 minutes"

### Skills (13)
- `/start-my-day` — Morning orchestrator with SIDDHI brief, quest/bounty planning
- `/close-my-day` — Evening review, harvest learnings, draft tomorrow
- `/checkpoint` — Save session state across terminal closes
- `/capture` — Universal capture router with domain detection
- `/braindump` — Raw thought → structured note with action items
- `/triage` — Process inbox items to correct IPARAG folders
- `/extract` — Pull atomic ideas from notes into Galaxy
- `/promote` — Move mature Area knowledge to Galaxy
- `/connect` — Find and suggest wikilinks between notes
- `/weekly-review` — Automated weekly summary and carryover
- `/consolidate` — Monthly knowledge synthesis and MOC updates
- `/task-sync` — Bi-directional Obsidian ↔ Todoist sync (requires Todoist)
- `/siddhi-session` — Track any long-term goal with structured weekly plans

### Vault
- IPARAG folder structure with READMEs (Inbox, Projects, Areas, Resources, Archives, Galaxy)
- SIDDHI area with Weekly Plans, Session Notes, Progress Log, sample Week-01
- SADHANA operating system with partnership model, principles, rhythms
- 2 example Galaxy notes demonstrating atomic note format
- Sample braindump in Inbox for `/triage` demo
- Daily note and SIDDHI session note templates

### Infrastructure
- `CLAUDE.md` with session startup protocol and Todoist optional handling
- L1 static cache with tag taxonomy, Architect's Codex theme, frontmatter standards, schedule
- State files for workflow tracking and session persistence
- Claude-guided setup via `SETUP.md` — paste one prompt, Claude configures everything
- Fallback `setup.sh` for scripted/manual configuration (macOS, Linux, Windows via WSL)
- Obsidian config: core plugins, daily notes path, appearance defaults
- Todoist integration fully optional — all skills degrade gracefully without it

### Theme
- The Architect's Codex vocabulary: Quests, Bounties, Drop Zone, Eternal Nodes, The Atlas
- Atlas lifecycle: Fragment → Map → Unique → Atlas
- Standard Obsidian callout mappings (Mission Briefing, Session Complete, etc.)
