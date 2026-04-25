# SMRITI — AI-Powered Second Brain

> Your personal knowledge system powered by [Obsidian](https://obsidian.md/) + [Claude Code](https://docs.anthropic.com/en/docs/claude-code). 13 skills, one `CLAUDE.md` file, no plugins required.

SMRITI turns Claude Code into a persistent AI companion that manages your notes, tracks your goals, and builds your personal knowledge graph — all from plain markdown.

---

## Philosophy — The Four Pillars

SMRITI is built on four Sanskrit-named pillars that work together:

**SMRITI** (Memory) — The vault itself. Your permanent, AI-searchable knowledge base built on Obsidian. Notes, connections, and atomic knowledge — all in plain markdown you own forever.

**SARATHI** (Charioteer) — Claude Code as your AI companion. 13 markdown skill files give it capabilities — morning briefs, knowledge extraction, inbox processing. No code, no plugins, just instructions.

**SADHANA** (Practice) — Your operating principles. The rules that govern how you and your AI companion work together. Customize these to reflect your values and working style.

**SIDDHI** (Achievement) — Your long-term goal pursuit framework. Track any ambitious multi-week goal — learning a skill, career transition, building a product, writing a book. Structured weekly plans with session management.

---

## What You Get

- **Morning/Evening orchestration** — `/start-my-day` and `/close-my-day` handle your daily workflow
- **Knowledge pipeline** — Capture → Triage → Extract → Promote → Galaxy (permanent knowledge)
- **SIDDHI goal tracking** — Structured weekly plans with session management via `/siddhi-session`
- **Task sync** — Optional bi-directional Todoist integration
- **Weekly/Monthly reviews** — Automated summaries and knowledge consolidation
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
my vault — detect paths, set up MCP, replace placeholders, create areas.
Walk me through it step by step.
```

That's it. Claude will auto-detect your system, configure the MCP connection, ask for your details, and set everything up.

When done:
- **Obsidian** — open this folder as a vault. This is your viewing and browsing layer.
- **Claude Code** — run skills here. Type `/start-my-day` in Claude Code to begin your first session.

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
01 - PROJECTS/       Active projects with clear end dates
02 - AREAS/          Ongoing responsibilities
  SIDDHI/            Your long-term goal pursuit
  SADHANA/           Operating principles
03 - RESOURCES/      Reference material
04 - ARCHIVES/       Completed/inactive items
05 - GALAXY (The Atlas)/  Permanent atomic knowledge
x Extra/             Templates, guides
```

---

## The 13 Skills

Skills are markdown instruction files in `.claude/skills/`. Claude Code reads them when you invoke a command — no code, no plugins.

| Skill | What it does | Todoist? |
|-------|-------------|----------|
| `/start-my-day` | Morning brief, daily note, task planning | Optional |
| `/close-my-day` | Evening review, harvest learnings, draft tomorrow | Optional |
| `/checkpoint` | Save session state across terminal closes | No |
| `/capture` | Quick-capture anything, auto-route by domain | Optional |
| `/braindump` | Raw thought → structured note with action items | Optional |
| `/triage` | Process inbox items to correct folders | No |
| `/extract` | Pull atomic ideas from notes into Galaxy | No |
| `/promote` | Move mature Area knowledge to Galaxy | No |
| `/connect` | Find and suggest wikilinks between notes | No |
| `/weekly-review` | Automated weekly summary and carryover | No |
| `/consolidate` | Monthly knowledge synthesis and MOC updates | No |
| `/task-sync` | Bi-directional Obsidian ↔ Todoist sync | Required |
| `/siddhi-session` | Track any long-term goal with structured weekly plans | No |

---

## How It Works

### The Knowledge Pipeline

```
Capture → Triage → Extract → Promote
  ↓         ↓         ↓         ↓
INBOX    AREAS    GALAXY    GALAXY
         RESOURCES   (atomic)  (synthesized)
```

1. **Capture** raw thoughts with `/capture` or `/braindump`
2. **Triage** inbox items to the right folder with `/triage`
3. **Extract** atomic ideas from rich notes with `/extract`
4. **Promote** mature knowledge to permanent Galaxy notes with `/promote`
5. **Connect** ideas across your vault with `/connect`

### Daily Flow

```
Morning:  /start-my-day  → Daily note, brief, quest planning
During:   /capture        → Quick-capture ideas and tasks
          /checkpoint     → Save state before closing terminal
Evening:  /close-my-day   → Review, harvest, plan tomorrow
```

### SIDDHI — Goal Tracking

```
/siddhi-session start  → Begin a study/work session
/siddhi-session close  → Log insights, update progress
/siddhi-session status → See where you stand
```

Track any long-term goal with weekly plans, session notes, progress logging, and Galaxy knowledge extraction.

---

## Customization

### Adding Areas
Create a new folder in `02 - AREAS/` with a `CLAUDE.md` file describing the area. Update L1 cache tags.

### Custom Tags
Edit `.claude/cache/L1-static.md` Section 1 to add your domain tags.

### Schedule
Edit `.claude/cache/L1-static.md` Section 6 to define your daily time blocks.

### Todoist
1. Install the [Todoist MCP server](https://github.com/greirson/mcp-todoist)
2. Run the setup prompt again or manually edit `.claude/cache/L1-static.md` Section 4

---

## Recommended Obsidian Plugins

SMRITI works without any plugins — Claude Code handles all note creation and editing. But these community plugins make the vault richer:

| Plugin | What it adds |
|--------|-------------|
| **Dataview** | Live queries — dashboards, progress tables, auto-counts |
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
