---
title: "Theme Guide"
description: "Optional vault theme — a recurring vocabulary, callout palette, and emoji set that gives daily/weekly notes consistent personality. Adopt as-is, customize, or skip entirely."
created: 2026-04-07
updated: 2026-05-10
tags: [smriti, sadhana/standards, type/standard]
---

# Theme Guide (Optional)

> **This is opt-in.** SMRITI works fine with plain vocabulary. The theme below gives the vault a consistent voice — useful if you want daily notes, weekly reviews, and AI output to all sound like one system. Skip it, swap it for your own metaphor, or adopt as-is.

> **Why have a theme at all?** Daily notes and weekly reviews are repetitive surfaces. A consistent vocabulary turns "Top 3 priorities" into something with character — making the routine less mechanical and the structure easier to remember. Pick whatever theme reflects your taste.

---

## How to Adopt

1. **Skim the vocabulary mapping below** — decide if any of it sounds like you.
2. **Either keep it, replace section-by-section, or drop it.** Nothing in SMRITI depends on the theme; skills work with plain vocabulary too.
3. **If you keep it:** update your daily-note template + weekly-review template to use the section headers from this guide.
4. **If you customize:** keep your mapping documented in this file so the system stays coherent.

The example theme below is "The Architect's Codex" — a dark-RPG / sci-fi / hacker aesthetic. Treat it as a worked example, not a prescription.

---

## Example Theme — The Architect's Codex

> Dark RPG mastery (Path of Exile / Diablo) × Sci-fi terminal × Hacker/Dev aesthetic × Git operations layer.

### Identity

| Element | Name |
|---------|------|
| Vault system | The Architect's Codex |
| Active state | ARCHITECT MODE |
| AI companion | SARATHI (Oracle) |
| Knowledge system | SMRITI (The Codex) |
| Mastery journey | Your long-arc goal (The Ascendancy) |
| Knowledge space | The Atlas |
| Build state | `build: ✅ / ⚠️ / ❌` |

---

### Vocabulary Mapping

#### Core (Combat / Adventure Layer)

| Generic | Themed |
|---------|--------|
| Daily note | Session log |
| Tasks / to-dos | Quests / contracts |
| Decisions | Codex entries |
| Issues / bugs | Active threats |
| Meetings / standups | Command feeds |
| Key learnings | Skills unlocked / XP earned |
| Inbox | Drop zone `[stash]` |
| Galaxy notes | Eternal nodes / Uniques |
| 1:1 meetings | Alliances / councils |
| Top 3 priorities | Active quests |
| Weekly review | Campaign review |
| Next week | Next campaign |
| End of day | Session complete |
| Wins | Victories |
| Reflection | Post-mortem |
| Study resources | Arsenal |
| Project milestones | Campaign milestones |
| Connections made | Warp links / linked nodes |
| Pre-meeting context | Pre-mission intel |
| Improvement log | Ascendancy tracker |
| Inbox zero | Drop zone clear |

#### Atlas Layer (Knowledge Space)

| Generic | Themed | Meaning |
|---------|--------|---------|
| Fleeting / seed note | **Fragment** | Raw, undeveloped capture — needs to be run |
| Working / in-progress note | **Map** | A note being actively developed |
| Galaxy / permanent note | **Unique** | Fully promoted, legendary atomic note |
| MOC / hub note | **Waypoint** | Permanent navigational anchor — activated by building links |
| 05 - GALAXY folder | **The Atlas** | The entire endgame knowledge map |
| Knowledge Promoter agent action | **Exalt** | Upgrading a Map to a Unique on the Atlas |
| Galaxy Extractor agent action | **Harvest** | Mining knowledge from a session into Atlas nodes |
| Outdated / conflicting note | **Corrupted** | Powerful but risky — flagged for review |

#### Code Layer (Git Operations)

| Generic | Themed | Meaning |
|---------|--------|---------|
| Raw capture (inbox) | `stash` | Uncommitted — lives in Drop Zone |
| Write / finalize a note | `commit` | Note properly written and saved |
| Synthesize two ideas | `merge` | Two notes or ideas combined into one |
| Weekly comparison | `diff` | What changed this week vs last |
| Publish externally | `push` / `deploy` | Blog post shipped, decision announced, feature released |
| Session was productive | `build: ✅` | Goals achieved, quests resolved |
| Session was partial | `build: ⚠️` | Blocked or incomplete — carry forward |
| Session failed | `build: ❌` | Investigate root cause — not "I failed" |
| Milestone marker | `tag v{N}` | Version a major achievement |

#### Knowledge Lifecycle (Combined)

```
Raw Capture  →  Written Note  →  Promoted Note  →  Knowledge Map
 Fragment         Map              Unique             Atlas
 (stash)         (commit)         (exalt)          (repository)
```

Drop Zone `[stash]` → commit → exalt → The Atlas

---

### Folder Display Names

Folder names are NOT renamed — only referred to by these names in outputs:

| Folder | Display Name |
|--------|-------------|
| 00 - INBOX | The Drop Zone `[stash]` |
| 01 - PROJECTS | Active Campaigns |
| 02 - AREAS | Domains |
| 03 - RESOURCES | The Arsenal |
| 04 - ARCHIVES | The Graveyard |
| 05 - GALAXY | The Atlas |

---

### Section Header Conventions (Daily Note)

| Old Section | New Section |
|-------------|-------------|
| `## Morning Prep` | `> [!abstract] ⚡ MISSION BRIEFING` (callout) |
| `## Top 3 Priorities` | `## ⚔️ Active Quests` |
| `## Day` | `## 📅 Session Log` |
| `## Standup / Meetings` | `## 📡 Command Feeds` |
| `## Decisions Today` | `## 📖 Codex Entries` |
| `## Issues / Troubleshooting` | `## 🔥 Active Threats` |
| `## PR Reviews` | `## 🔍 Code Terminal` |
| `## Action Items` | `## 🗡️ Quest Board` |
| `## Key Learnings` | `## 🧠 Skill Unlocked` |
| `## Captures` | `## 💾 Raw Cache` |
| `## Questions` | `## ❓ Unsolved` |
| `## Connections Made` | `## 🔗 Warp Links` |
| `## End of Day` | `> [!success] 🏆 SESSION COMPLETE` (callout) |

---

### Callout System

#### Standard Callouts (Obsidian built-in, restyled)

| Callout | Identity | When to Use |
|---------|----------|-------------|
| `[!abstract]` | ⚡ MISSION BRIEFING / ARCHITECT MODE | Morning brief, digests, scans, pulse checks |
| `[!tip]` | 🔮 SARATHI / Oracle's Counsel | Guidance, instructions, best practice |
| `[!warning]` | ⚠️ THREAT DETECTED | Alerts, blockers, overdue items |
| `[!danger]` | 💀 CRITICAL | Critical issues, prod failures |
| `[!success]` | 🏆 SESSION COMPLETE / QUEST COMPLETE | EOD summary, completions, checkpoints |
| `[!check]` | ✅ SYSTEMS ONLINE | All-clear status, health checks |
| `[!info]` | 📖 CODEX ENTRY | Reference data, neutral information |
| `[!question]` | ❓ UNSOLVED | Open questions, unresolved threads |
| `[!note]` | 💻 TERMINAL | Terminal-style notes, code context |
| `[!book]` | ⚔️ CAMPAIGN CLOSED | Weekly review (Friday) |
| `[!graduation-cap]` | 🧠 ASCENDANCY GRIND COMPLETE | Study day summary |

#### Custom Callouts (CSS-defined in `architects-codex.css` — see snippet)

| Callout | Identity | When to Use |
|---------|----------|-------------|
| `[!codex]` | 📖 CODEX ENTRY | ADRs, reviews, logged decisions |
| `[!ally]` | ⚔️ ALLIANCE | 1:1 meetings — prep and close |
| `[!quest]` | ⚔️ CERTIFICATION QUEST | Certification or milestone notes |
| `[!threat]` | 🔥 ACTIVE THREAT | Issue tracking notes |
| `[!pattern]` | 🔮 PATTERN UNLOCKED | Documented recurring patterns |
| `[!deploy]` | ⚙️ PROTOCOL LOADED | Runbooks, operational procedures |
| `[!field-report]` | 📡 FIELD REPORT | Captured items, meeting routing |
| `[!unique]` | ⭐ UNIQUE NODE | Galaxy note header — permanent (legendary gold) |
| `[!fragment]` | 〇 FRAGMENT | Seed/fleeting note in Drop Zone |
| `[!waypoint]` | 🗺️ WAYPOINT ACTIVATED | MOC/hub note creation |
| `[!atlas]` | 🗺️ ATLAS | Knowledge map overview |
| `[!decision]` | ⚖️ DECISION POINT | Inline decision highlights |
| `[!objective]` | 🎯 OBJECTIVE | Goal/target setting |
| `[!boss]` | 💀 BOSS ENCOUNTER | Major blockers, critical challenges |
| `[!lore]` | 📜 LORE | Historical context, background knowledge |
| `[!xp]` | ⚡ XP EARNED | Skills unlocked, learning milestones |
| `[!radar]` | 📡 THREAT RADAR | Weekly threat summary in campaign reviews |

---

### Emoji Palette

| Category | Emojis | Use For |
|----------|--------|---------|
| Combat / Quests | ⚔️ 🗡️ 🛡️ 🏹 | Tasks, priorities, active work |
| Dark Fantasy | 🔮 🌑 💀 | Decisions, risks, dark themes |
| Sci-Fi | 🚀 🛸 🌌 ⭐ | Progress, future, space/scale |
| Intel / Radar | 📡 🔭 🔬 | Meetings, research, scanning |
| Tech / Code | 💻 ⌨️ ⚙️ 🔧 🖥️ | Dev work, code, systems |
| Achievement | 🏆 🎯 🔑 🔓 | Wins, unlocks, goals |
| Energy / Power | ⚡ 🔥 💥 | Power, urgency, critical |
| Intelligence | 🧠 💡 | Learning, insights, ideas |
| Data / Storage | 💾 📟 🗂️ | Captures, cache, storage |
| Navigation | ◀ ▶ 🗺️ | Navigation, waypoints, links |
| Growth | 🌱 🌿 🌌 | Personal, mastery, galaxy |
| Atlas / Nodes | 🗺️ 🔵 ⭐ 🟡 | Waypoints, Uniques, Atlas nodes, Maps |
| Build Status | ✅ ⚠️ ❌ | `build:` outcomes in Session Log |

---

### Navigation Format

```
◀ [[{yesterday}|PREV SESSION]] ·⚡· [[{tomorrow}|NEXT SESSION]] ▶
```

---

### Companion Output Header

Morning brief header (used by `/start-my-day`):

```
> [!abstract] ⚡ ARCHITECT MODE — {Day}, {Date}
> **Mission:** {day focus}
> `build: pending` · Atlas: {node count} · Drop Zone: {fragment count}
```

---

### Helper Text Style

| Context | Style |
|---------|-------|
| Auto-filled fields | `_⚡ Loaded by SARATHI — /skill-name_` |
| Boot instructions | `*Boot sequence: 3 quests max. Outcomes — not grind.*` |
| Auto-harvested | `_⚡ Auto-harvested by SARATHI — /close-my-day_` |
| Quest board hint | `*Spawned during the session — harvested at EOD by SARATHI*` |
| Build status | `` `build: ✅` · {X} quests resolved · {X} nodes exalted `` |
| Stash hint | `*[stash] — uncommitted. Run /triage to commit.*` |

---

### Live Examples

#### Session Complete (EOD callout)
```
> [!success] 🏆 SESSION COMPLETE
> `build: ✅` · 2 quests resolved · 1 node exalted · diff logged
> _⚡ Auto-harvested by SARATHI — /close-my-day_
```

#### Campaign Closed (Weekly Review)
```
> [!book] ⚔️ CAMPAIGN CLOSED — Week {N}
> `diff --week {N-1}..{N}` · commits: {notes written} · exalts: {nodes promoted} · Atlas: {total nodes}
```

#### Unique Node (Galaxy note header)
```
> [!unique] ⭐ UNIQUE NODE
> `exalted: {date}` · `harvested from: [[{source note}]]`
```

#### Waypoint Activated (MOC creation)
```
> [!waypoint] 🗺️ WAYPOINT ACTIVATED — {MOC name}
> Navigational node linking {X} maps on the Atlas
```

---

## Customizing Your Own Theme

If the Architect's Codex isn't your style:

1. **Replace identity names** (vault system, active state, AI companion, knowledge space) with vocabulary that resonates with you.
2. **Pick a vocabulary mapping table** — generic columns stay, themed column gets your words.
3. **Choose one consistent metaphor.** Mixing two (RPG + chef + space-opera) feels chaotic. Pick one and let it pull through every section header.
4. **Update daily-note + weekly-review templates** with your section headers.
5. **Keep CSS optional.** Vocabulary alone works without custom callouts.

The point isn't the specific theme — it's having *a* consistent voice. Even a minimal theme ("Logbook" instead of "Session Log") is enough.

---

## Inspirations (for the example theme)

- **Path of Exile** — Atlas of Worlds, Waypoints, Passive Tree, Exile ethos, Exalt, Harvest league
- **Diablo 4** — Codex of Power, dark gothic tone, Paragon Board, Sanctum
- **Sci-fi (Dune, Blade Runner, Matrix)** — Holographic terminal, Oracle, Mentat
- **Hacker/Dev** — Terminal output, deploy logs, build status, git operations
