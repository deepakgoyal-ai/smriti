# SMRITI — AI-Powered Second Brain

> Your personal knowledge system powered by [Obsidian](https://obsidian.md/) + [Claude Code](https://docs.anthropic.com/en/docs/claude-code). 6 skills, 8 agents, 8 Standards, one `CLAUDE.md` — no plugins required.

SMRITI turns Claude Code into a persistent AI companion that manages your notes, tracks your goals, and builds your personal knowledge graph — all from plain markdown.

---

## What's New in v2.1 — The Automation Release

> **Minor release — additive, drop-in.** No vault migration; same 6 skills + 8 agents. If you're on v2.0, just pull.

- **Cadence engine** — recurring Initiatives surface when due and roll themselves forward on completion (`cadence-scan.sh` + `cadence-roll.sh`); new `auto_scaffold` + `nth_weekday` frontmatter fields. Wired into `/start-my-day` + `/close-my-day`, inline, no cron.
- **Habit system** — file-per-habit with a `phase_65` daily check-in; `/close-my-day` captures your metrics, walks back the streak window, and flags misses. Ships with a worked example.
- **Native statusline** — a 5-row live HUD in Claude Code (per-area project counts, today's Quests/Bounties, inbox, weekly rollup, model + context bar). Areas auto-derived from your folders; the whole HUD reads from your vault files — **no Todoist required**. See `SETUP.md` Step 7.5.
- **No crons, no new skills/agents** — the automation layer is all skill-invoked local bash.

## What's New in v2.0

> **Major release — three structural revamps.** Users on v1.0 should read the migration walk in `SETUP.md` before upgrading; this is not a drop-in update.

1. **Skills + Agents architecture** — v1.0 had 13 skills; v2.0 ships **6 user-facing skills** + **8 agents** dispatched by those skills for heavy lifts. Smaller skill surface, clearer separation of concerns, lower token cost per invocation.
2. **Project Structure** — Per-area Project folders (`01 - PROJECTS/{Area}/`), an 18-field locked frontmatter schema, and a canonical Epic / Task / Sub Task hierarchy via [Project Template](02%20-%20AREAS/SADHANA/Standards/Project%20Template.md).
3. **Area Playbook** — Every Area gets a Playbook with canonical sections (Mission · Operating Rhythm · Initiative Index · Library · Signal Log · Cross-cuts). See the worked example at `02 - AREAS/Example-Area/Example-Area Playbook.md`.

Plus **8 canonical Standards** under `02 - AREAS/SADHANA/Standards/` governing how you author skills, manage permissions, route models, and tag notes.

---

## Philosophy — The Four Pillars

SMRITI is built on four Sanskrit-named pillars that work together:

**SMRITI** (Memory) — The vault itself. Your permanent, AI-searchable knowledge base built on Obsidian. Notes, connections, and atomic knowledge — all in plain markdown you own forever.

**SARATHI** (Charioteer) — Claude Code as your AI companion. Skill markdown files give it user-facing commands; agent markdown files give it specialized sub-capabilities. No code, no plugins, just instructions.

**SADHANA** (Practice) — Your operating principles + the Standards that govern how the system works. Customize these to reflect your values and working style.

**SIDDHI** (Achievement) — Your long-term goal pursuit framework. Track any ambitious multi-week goal — learning a skill, career transition, building a product, writing a book. (Note: the dedicated goal-tracking skill returns in a future iteration; v2.0 ships the structure but not the bespoke skill.)

---

## What You Get

- **Morning/Evening orchestration** — `/start-my-day` and `/close-my-day` handle your daily workflow
- **Knowledge pipeline** — Capture → Triage → Extract → Promote → Galaxy (permanent knowledge), via skills + agents
- **Project Structure** — 18-field schema · Epic / Task / Sub Task hierarchy · per-area folders
- **Area Playbook** — canonical sections for every Area in your vault
- **8 Standards** — Project Template · Initiative Index · Frontmatter · Tag Taxonomy · Theme Guide · Skill Authoring · Permissions · Model Routing
- **Optional Todoist sync** — bi-directional via the Task Sync agent
- **Weekly/Monthly reviews** — via Weekly Review agent + `/consolidate` skill
- **Session persistence** — `/checkpoint` saves your work across terminal sessions

---

## Quick Start (3 steps)

### Prerequisites
- [Obsidian](https://obsidian.md/) installed (free)
- [Claude Code](https://docs.anthropic.com/en/docs/claude-code) installed (requires Claude subscription)

### Setup

```bash
# 1. Clone
git clone https://github.com/deepakgoyal-ai/smriti.git

# 2. Open Claude Code in the vault
cd smriti
claude

# 3. Paste this prompt:
```

```
Set up SMRITI for me. Read SETUP.md and follow the instructions to configure
my vault — detect paths, set up MCP, replace placeholders, create my first Area.
Walk me through it step by step.
```

That's it. Claude will auto-detect your system, configure the MCP connection, ask for your details, and set everything up.

When done:
- **Obsidian** — open this folder as a vault. This is your viewing and browsing layer.
- **Claude Code** — run skills here. Type `/start-my-day` in Claude Code to begin your first session.

**Migrating from v1.0?** `SETUP.md` has a dedicated "Migrating from v1.0" section. Read it first — v2.0 changes the vault layout and skill→agent surface.

**Which Claude plan?**

| Plan | Best for | SMRITI experience |
|------|----------|-------------------|
| **Free** | Trying it out | Basic skills work but you'll hit rate limits quickly |
| **Pro** ($20/mo) | Daily use | Comfortable for morning/evening routines and captures |
| **Max** ($100/mo) | Power use | Deep research, extended thinking, heavy skill usage |

---

## Manual Setup

If you prefer to configure manually, or if the guided setup had issues:

1. Edit `CLAUDE.md` — replace `{{YOUR_NAME}}` and `{{YOUR_DESCRIPTION}}`
2. Edit `.claude/cache/L1-static.md` — set rebuild date, fill Todoist IDs (if using), define your schedule
3. Add the Obsidian MCP server to `~/.claude.json`:
```json
{
  "mcpServers": {
    "obsidian": {
      "type": "stdio",
      "command": "npx",
      "args": ["@bitbonsai/mcpvault@0.11.0", "/path/to/your/vault"]
    }
  }
}
```
4. Open the folder as an Obsidian vault
5. Run `claude` in the directory and type `/start-my-day`

> **Windows users:** Claude Code and Obsidian both work on Windows. Use WSL or Git Bash for the clone step. The guided setup (Step 3 above) works on all platforms.

---

## Vault Structure (IPARAG)

```
00 - INBOX/          Drop Zone — capture everything here first
  Daily Notes/       Your daily session logs
01 - PROJECTS/       Active projects (per-area folders)
  Example-Area/      Worked example Project file
02 - AREAS/          Ongoing responsibilities
  Example-Area/      Worked example Area (Playbook + CLAUDE.md)
  SADHANA/           Operating principles + 8 canonical Standards
03 - RESOURCES/      Reference material
04 - ARCHIVES/       Completed/inactive items
05 - GALAXY (The Atlas)/  Permanent atomic knowledge
x Extra/             Templates, guides
```

---

## The 6 Skills + 8 Agents

Skills are user-facing markdown commands in `.claude/skills/`. Agents are specialized sub-capabilities in `.claude/agents/` dispatched by skills for heavy lifts.

### Skills (6 — user-invocable)

| Skill | What it does | Todoist? |
|-------|-------------|----------|
| `/start-my-day` | Morning brief, daily note, task planning | Optional |
| `/close-my-day` | Evening review, harvest learnings, draft tomorrow | Optional |
| `/checkpoint` | Save session state across terminal closes | No |
| `/braindump` | Raw thought → structured note with action items | Optional |
| `/triage` | Process inbox items to correct folders | No |
| `/consolidate` | Monthly knowledge synthesis and MOC updates | No |

### Agents (8 — dispatched by skills)

| Agent | Role |
|-------|------|
| SARATHI | Personal AI companion archetype (universal) |
| Galaxy Extractor | Pull atomic ideas from notes into Galaxy |
| Knowledge Promoter | Promote mature Area knowledge to Galaxy |
| Auto-Link | Find and suggest wikilinks between notes |
| Weekly Review | Automated weekly summary and carryover |
| Inbox Triage | Heavy classification pass on inbox items |
| Task Sync | Bi-directional Obsidian ↔ Todoist sync |
| Librarian | Vault hygiene, broken-link detection, orphan cleanup |

---

## How It Works

### The Knowledge Pipeline

```
Capture → Triage → Extract → Promote
  ↓         ↓         ↓         ↓
INBOX    AREAS    GALAXY    GALAXY
         RESOURCES   (atomic)  (synthesized)
```

1. **Capture** raw thoughts with `/braindump`
2. **Triage** inbox items to the right folder with `/triage` (dispatches Inbox Triage agent)
3. **Extract** atomic ideas via the Galaxy Extractor agent
4. **Promote** mature knowledge to permanent Galaxy notes via the Knowledge Promoter agent
5. **Connect** ideas across your vault via the Auto-Link agent (cascaded from `/close-my-day` on Fridays)

### Daily Flow

```
Morning:  /start-my-day  → Daily note, brief, quest planning
During:   /braindump      → Capture ideas and tasks
          /checkpoint     → Save state before closing terminal
Evening:  /close-my-day   → Review, harvest, plan tomorrow
```

---

## Standards (governing docs)

8 canonical Standards live under `02 - AREAS/SADHANA/Standards/`. Read these once; they're the rulebook:

| Standard | Governs |
|---|---|
| [Project Template](02%20-%20AREAS/SADHANA/Standards/Project%20Template.md) | 18-field frontmatter · Epic / Task / Sub Task hierarchy · file naming |
| [Initiative Index Standard](02%20-%20AREAS/SADHANA/Standards/Initiative%20Index%20Standard.md) | Single Project-file surface · status vocabulary · Todoist mapping |
| [Frontmatter Standards](02%20-%20AREAS/SADHANA/Standards/Frontmatter%20Standards.md) | 5-field minimum on every note · per-note-type extras · file naming |
| [Tag Taxonomy](02%20-%20AREAS/SADHANA/Standards/Tag%20Taxonomy.md) | Closed tag set · namespaces · retired-tag pattern |
| [Theme Guide](02%20-%20AREAS/SADHANA/Standards/Theme%20Guide.md) | **Opt-in** vault theme (vocabulary, callouts, emoji palette) |
| [Skill Authoring Standard](02%20-%20AREAS/SADHANA/Standards/Skill%20Authoring%20Standard.md) | Skill size limit · frontmatter · pre-add gate · sub-agent patterns |
| [Permissions Standard](02%20-%20AREAS/SADHANA/Standards/Permissions%20Standard.md) | 3-question pre-add gate · anti-patterns · known harness limits |
| [Model Routing Standard](02%20-%20AREAS/SADHANA/Standards/Model%20Routing%20Standard.md) | Haiku / Sonnet / Opus routing by task class |

---

## Customization

### Adding Areas
Copy `02 - AREAS/Example-Area/` (Playbook + CLAUDE.md), rename, fill placeholders. Create matching `01 - PROJECTS/{Your-Area}/` folder. Update L1 cache tags.

### Custom Tags
Edit `.claude/cache/L1-static.md` Section 1 to add your domain tags. Per the [Tag Taxonomy](02%20-%20AREAS/SADHANA/Standards/Tag%20Taxonomy.md) — closed set, no freeform.

### Schedule
Edit `.claude/cache/L1-static.md` Section 9 (Operating Rhythm) to define your daily time blocks.

### Todoist
1. Install the [Todoist MCP server](https://github.com/greirson/mcp-todoist)
2. Re-run `setup.sh` and answer yes to the Todoist prompt — OR manually substitute the Sprint Board placeholders in `.claude/cache/L1-static.md` Section 5 and `02 - AREAS/SADHANA/Todoist Sync Rules.md`

### Theme
The [Theme Guide](02%20-%20AREAS/SADHANA/Standards/Theme%20Guide.md) is **opt-in**. Adopt the example "Architect's Codex" theme, customize your own, or skip entirely — SMRITI works with plain vocabulary too.

---

## Recommended Obsidian Plugins

SMRITI works without any plugins — Claude Code handles all note creation and editing. But these community plugins make the vault richer:

| Plugin | What it adds |
|--------|-------------|
| **Dataview** | Live queries — Initiative Index tables, progress dashboards, auto-counts |
| **MetaBind** | Inline form controls for the Project Template Quick Edit block |
| **Templater** | Dynamic templates with date math and variables |
| **Calendar** | Visual daily note navigation |
| **Graph View** (built-in) | Visualize your knowledge graph |

None are required. Add them as your vault grows.

---

## Requirements

| Tool | Required? | Cost |
|------|-----------|------|
| [Obsidian](https://obsidian.md/) | Yes | Free |
| [Claude Code](https://docs.anthropic.com/en/docs/claude-code) | Yes | Claude subscription (Pro recommended) |
| [Todoist](https://todoist.com/) + [MCP](https://github.com/greirson/mcp-todoist) | No | Todoist Pro ($5/mo) |

---

## License

MIT — use it, modify it, make it yours.

---

Built by [Deepak Goyal](https://deepakgoyal.ai).
