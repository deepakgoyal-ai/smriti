# Changelog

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
