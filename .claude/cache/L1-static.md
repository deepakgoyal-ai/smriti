---
name: L1 Static Cache
description: Pre-assembled static context for all SMRITI skills + agents. One Read replaces 5-10.
rebuilt: {{YYYY-MM-DD}}
sources:
  - 02 - AREAS/SADHANA/Standards/Tag Taxonomy.md
  - 02 - AREAS/SADHANA/Standards/Theme Guide.md
  - 02 - AREAS/SADHANA/Standards/Frontmatter Standards.md
  - 02 - AREAS/SADHANA/Standards/Initiative Index Standard.md
  - 02 - AREAS/SADHANA/Standards/Project Template.md
  - 02 - AREAS/SADHANA/Todoist Sync Rules.md
  - 02 - AREAS/SADHANA/CLAUDE.md
  - 02 - AREAS/{Area}/CLAUDE.md (one row per area you create)
trigger: Manual rebuild via "rebuild cache" or after major structural changes (new areas, tag taxonomy edits, theme guide updates, CLAUDE.md rewrites, agent changes, sync rule rewrites)
---

# L1 Static Cache

> Single-read context for all SMRITI skills + agents. Replaces reading 5-10 files per invocation.
>
> **How to use this template:** the structural sections (1-7) are the SMRITI v2.0 spec — keep them as-is. Customize the area-specific sections (8-9) to reflect your domains and rhythm. Re-read this file after every structural change to your vault.
>
> **Two-tier cache (as of v2.1):** this file (`L1-static.md`) is the *static* tier — hand-authored / rebuilt only on structural changes, safe to Read once per session. It is distinct from the *live* runtime cache `.claude/cache/statusline-state`, which `statusline-cache.sh` regenerates on every `/start-my-day` and `/close-my-day` (per-area counts, today's Quests/Bounties, weekly rollup). Static = durable context you Read; live = volatile HUD data, git-ignored, never Read by skills.

---

## 1. Tag Taxonomy (valid tags only)

> Source: `02 - AREAS/SADHANA/Standards/Tag Taxonomy.md`. Add/remove tags here AND in the canonical Standards file together.

**Domains:** `#smriti` `#personal`
<!-- Add your own domains as you create areas — e.g., `#work`, `#learning`, `#health`, `#brand` -->

**Note types** (exactly one per note):
`#note/atomic` `#note/moc` `#note/literature` `#note/book` `#note/meeting` `#note/daily` `#note/learning` `#note/weekly-review` `#note/code-snippet` `#note/blog` `#note/1on1` `#note/decision` `#note/runbook`

**Status:** `#status/inbox` `#status/active` `#status/done` `#status/archived`

**Topics:** `#topic/pkm` `#topic/ai` `#topic/architecture` `#topic/leadership`
<!-- Add your own topics — e.g., `#topic/python`, `#topic/rag`, `#topic/devops` -->

**Project label tags** (applied to Project files + their Tasks): `area/{area-lower}` · `type/{X}` · `project/{id}`

---

## 2. Theme — The Architect's Codex (OPTIONAL)

> Source: `02 - AREAS/SADHANA/Standards/Theme Guide.md`. Theme is optional — strip if you prefer plain output. If you keep it, use the vocabulary in skill outputs for a consistent voice.

**Vocabulary:**

| Generic | Themed |
|---------|--------|
| Daily note | Session log |
| Tasks / to-dos | Quests / Bounties |
| Decisions | Codex entries |
| Issues / bugs | Active threats |
| Meetings / standups | Command feeds |
| Key learnings | Skills unlocked / XP earned |
| Inbox | Drop zone |
| Galaxy notes | Eternal nodes / Uniques |
| 1:1 meetings | Alliances / councils |
| Top priorities | Active quests |
| Weekly review | Campaign review |
| End of day | Session complete |
| Wins | Victories |
| Study resources | Arsenal |
| MOC / hub note | Waypoint |
| Galaxy folder | The Atlas |

**Atlas lifecycle:** `Fragment (stash)` → `Map (commit)` → `Unique (exalt)` → `Atlas (repository)`

**Folder display names:**
`00-INBOX` = Drop Zone | `01-PROJECTS` = Active Campaigns | `02-AREAS` = Domains | `03-RESOURCES` = The Arsenal | `04-ARCHIVES` = The Graveyard | `05-GALAXY` = The Atlas

**Callouts (standard Obsidian, restyled):**
`[!abstract]` = MISSION BRIEFING | `[!tip]` = ORACLE'S COUNSEL | `[!warning]` = THREAT DETECTED | `[!danger]` = CRITICAL | `[!success]` = SESSION COMPLETE | `[!check]` = SYSTEMS ONLINE | `[!info]` = CODEX ENTRY | `[!question]` = UNSOLVED | `[!quote]` = Daily Intention

**Daily note headers (when theme on):**
`> [!abstract] ⚡ MISSION BRIEFING` | `## ⚔️ Active Quests` | `## 📅 Session Log` | `## 📡 Command Feeds` | `## 📖 Codex Entries` | `## 🔥 Active Threats` | `## 🧠 Skill Unlocked` | `## ❓ Unsolved` | `## 🔗 Warp Links` | `> [!success] 🏆 SESSION COMPLETE`

---

## 3. Frontmatter Standards

> Source: `02 - AREAS/SADHANA/Standards/Frontmatter Standards.md`. 5-field minimum on every note · 18-field locked schema for Project files.

### Required minimum (every `.md` file) — 5 fields

```yaml
---
title: "Human-readable title"
description: "One-line description — load-bearing for AI retrieval, Dataview, Galaxy preview."
created: YYYY-MM-DD
updated: YYYY-MM-DD
tags: [at-least-one-tag-from-taxonomy]
---
```

| Field | Notes |
|-------|-------|
| `title` | Descriptive. Galaxy notes use assertion-style titles. Can differ from filename. |
| `description` | **AI-load-bearing.** Used by retrieval, search, MOC previews. Don't leave empty. |
| `created` | Set on first save; never changes. |
| `updated` | Bump on meaningful edits (not typo fixes). |
| `tags` | At least one from Tag Taxonomy. No freeform tags. |

**Hard exclude (no required frontmatter):** `00 - INBOX/Daily Notes/*.md` · `*Template*.md` · `CLAUDE.md` · `README.md` · `.claude/` internals.

### Project (PP) files — 18-field locked schema

> Canonical source: `Standards/Project Template.md` · `Standards/Initiative Index Standard.md`. Used for **every** Initiative file at `01 - PROJECTS/{area}/{NNN}-{slug}.md`. Initiatives use a Project file regardless of size — no companion `Initiatives.md`.

```yaml
---
id: {area}-{NNN}                # e.g., work-046, learning-014
title: ""
description: ""
complexity: simple              # simple (flat Tasks) | full (Epic/Task/Sub Task)
status: triaged                 # 8 values (see below)
priority: P3                    # P1 / P2 / P3 / P4
effort: 2h                      # 15m / 30m / 1h / 2h / 4h / half-day / full-day
todoist_sync: true              # default true; false suppresses Todoist staging
recurring: false                # true for cadence Initiatives (vault iteration counter)
recurrence:                     # daily / weekly / monthly / quarterly / annual
iteration:                      # current iteration number (when recurring: true)
retired:                        # date — set when retiring a recurring Initiative
planned:                        # target start/ship date
completed:                      # date — Todoist is SoT (synced from completed_at)
tags: []                        # {area-lower} · area/{area} · type/{X} · project/{id}
created: YYYY-MM-DD
updated: YYYY-MM-DD
legacy:                         # optional — old ID if migrated
---
```

**Field count: 18.** `category` is per-Task in Todoist (Sprint Board lane), not per-Project.

**Status vocabulary (8 values):**

| Value | Meaning |
|---|---|
| `inbox` | Captured, not yet triaged. No effort, no priority. |
| `triaged` | Scored, effort estimated, ready for sprint pickup |
| `active` | In flight — typically in Todoist `Planned` |
| `blocked` | Has a dependency or external trigger pending |
| `review` | Work shipped, awaiting verification before flipping to `done` |
| `parked` | Paused with explicit re-eval trigger captured |
| `done` | Complete + verified |
| `cancelled` | Abandoned post-triage; won't be revisited |

**Priority scale (P1-P4 — same as Todoist, 1:1 no mapping):**

| Priority | Meaning |
|---|---|
| **P1** | Critical · this week · blocking · ship soon |
| **P2** | High · this sprint commitment · scheduled |
| **P3** | Medium · this quarter · default for triaged work |
| **P4** | Low · someday/maybe · icebox-eligible |

### Other note-type frontmatter

| Type | Key extra fields |
|------|-----------------|
| `note/atomic` (Galaxy/Unique) | `source`, `confidence` (high/medium/low), `related` |
| `note/moc` (Waypoint) | standard only |
| `note/daily` | `date`, `day`, `topics` |
| `note/meeting` | `date`, `attendees` |
| `note/book` | `author`, `publisher`, `publish` |
| `note/literature` | `authors`, `source_type`, `url` |

### File naming

| Type | Pattern |
|------|---------|
| Daily notes | `YYYY-MM-DD.md` |
| Dated notes (meetings, briefs) | `YYYY-MM-DD-descriptive-slug.md` |
| Galaxy notes (Uniques) | `Assertion title.md` |
| Projects (Initiatives) | `{NNN}-{kebab-slug}.md` (per area folder) |
| MOCs (Waypoints) | `MOC - Topic.md` |
| ADRs | `ADR-NNN-Title.md` |

---

## 4. Initiative Index Standard (canonical model)

> Source: `02 - AREAS/SADHANA/Standards/Initiative Index Standard.md`.

**Single surface:** Every actionable Initiative is a Project file at `01 - PROJECTS/{area}/{NNN}-{slug}.md`. **No companion `Initiatives.md` files.** Each Playbook's `## Initiative Index` renders Open + Closed via Dataview queries scoped to `01 - PROJECTS/{area}/`.

**ID convention:** `{area}-{NNN}` — three-digit sequential per area. Examples: `work-001` · `learning-014` · `personal-003`.

- Filesystem-derived: next ID = `ls 01 - PROJECTS/{area}/` → max prefix + 1
- **No reuse** — once assigned, never reassigned. Drop = `status: cancelled`, file stays in place
- ID, filename prefix, and frontmatter `id` field always agree

**Complexity flag (`simple` vs `full`):**

| Flag | Body section | When to use |
|---|---|---|
| `simple` | `## 🔄 Iterations` (Iteration N → Tasks → optional Sub Tasks) | Single concern · holds in one head · no Epic decomposition |
| `full` | `## 📚 Epics` (Epic N → Tasks → optional Sub Tasks) | Multi-Epic phases · design uncertainty · cross-cutting · Sub Tasks needed |

**Promotion path:** flip `complexity: simple` → `full` mid-flight, refactor body. Same file, same id.

**Recurring Initiatives:** `recurring: true` + `recurrence: weekly|monthly|quarterly|annual` + `iteration: N`. Each iteration = its own block; tasks sync to Todoist as **one-shot** (NOT native recurring). Sunday `/close-my-day` detects next-recurrence trigger and prompts iteration N+1 scaffold.

**Anti-patterns:**

- ❌ Embedding Initiative tables in Playbook (use Dataview queries)
- ❌ Companion `Initiatives.md` files (retired)
- ❌ Reusing IDs (tombstone with `status: cancelled` instead)
- ❌ Mid-sprint re-ordering (only Sunday close moves closed items)
- ❌ Recurring Initiatives as native Todoist recurring tasks
- ❌ Listing reference docs as Initiative files (Library section in Playbook)

---

## 5. Todoist Sync Rules v2.0 (summary)

> Source: `02 - AREAS/SADHANA/Todoist Sync Rules.md`. Full doc has the field-level map + edge cases — this is the at-a-glance summary.

### Core mental model

| Vault is SoT for | Todoist is SoT for |
|---|---|
| Project file structure (Epics · Tasks · Sub Tasks) | Task open/closed state (completion) |
| Task title · description · priority · effort · tags · planned date | Sprint Board lane assignment (per-task — Category::) |
| `completed` field on Tasks (skill writes from Todoist truth) | — |

### Sprint Board scope (Todoist project)

- **Sprint Board project_id:** `{{SPRINT_BOARD_PROJECT_ID}}` — the only project this sync touches.
- All other Todoist projects are off-limits — never read, never write.

**Sprint Board sections (canonical):**

| Section | ID |
|---------|-----|
| Inbox | `{{SPRINT_BOARD_INBOX_ID}}` |
| Percolating | `{{SPRINT_BOARD_PERCOLATING_ID}}` |
| Backlog | `{{SPRINT_BOARD_BACKLOG_ID}}` |
| Planned | `{{SPRINT_BOARD_PLANNED_ID}}` |
| Icebox | `{{SPRINT_BOARD_ICEBOX_ID}}` |

> Placeholders are substituted by `setup.sh` if you opt into Todoist. Without Todoist, every skill skips the sync paths and just writes vault content.

### Linking primitive

Every synced vault checkbox carries an HTML-comment **tid**:

```markdown
- [ ] **T1.1: Backfill review anchor** <!-- tid:abc123 -->
```

- Bolded label follows `Project Template` (Epic/Task/Sub Task numbering).
- Tid is appended at end of line by Task Sync agent on first creation. **Do not hand-edit tids.**
- Lookup is O(1) via tid; titles, labels, even Epic placement may shift in vault without breaking the link.

**Todoist task representation:**

- **Title:** prefixed — `[{project-id} {task-id}] {clean task name}` (e.g., `[work-046 T1.1] Backfill review anchor`).
- **Description:** `Source: [[file]] · {one-line context}`.
- **Labels:** `area/{area}` · `type/{X}` · `project/{id}` · `effort/{Nh}`. Optional: `context/{X}`, `day/{X}`.
- **Priority:** P1–P4 mirror of vault (1:1).

### Single creation gate

Only **one agent** auto-creates Todoist tasks from vault content:

| Trigger | What happens |
|---|---|
| **Sunday `/close-my-day` Phase 6** | Dispatches Task Sync agent end-to-end: pushes new vault Tasks → Todoist, pulls completions back, surfaces orphans + stale tasks. |
| Manual "sync now" phrase trigger | Same logic, ad-hoc when an urgent item must reach Todoist before next Sunday. |

**All other skills are capture-only into the vault.** Task Sync agent is the single creation gate.

### Per-folder sync matrix

| Path / pattern | Sync? | What syncs | Notes |
|---|---|---|---|
| `01 - PROJECTS/{area}/*.md` | **Yes** (per-file flag) | Tasks + Sub Tasks under `## 📚 Epics` or `## 🔄 Iterations` | Requires `todoist_sync: true` in frontmatter. |
| `00 - INBOX/Daily Notes/{date}.md` | **Yes** | Quests + Bounties checkboxes only | Today's commitment. tids copied from Sprint Board picks. |
| All other vault folders | **No** | — | Reference docs, Galaxy, Archives, RESOURCES, CLAUDE.md, x Extra — all excluded. |

### Completion flow (Todoist SoT, single direction)

1. User marks task complete in Todoist (mobile, web, or MCP).
2. `/close-my-day` Phase 1 dispatches Task Sync agent to pull completed tasks since last run.
3. For each: agent greps vault for tid → ticks Daily Note checkbox + Project Task/Sub Task + writes `**Completed::** YYYY-MM-DD`.
4. If closed Task is the last open Task in its Project file, frontmatter `completed: YYYY-MM-DD` updates.

### Sprint Board lane — `Category::` field

Each Task in a Project file carries `**Category::**` matching one of the 5 Sprint Board section names (`Inbox` · `Percolating` · `Backlog` · `Planned` · `Icebox`). Task Sync agent reads it on every scan and pushes the task to the matching section.

**Default rule:** `Planned::` has a date → `Category:: Planned`. `Planned::` is `—` → `Category:: Backlog`.

---

## 6. Skill + Agent Responsibilities (v2.0)

> **6 user-invocable SKILLs** + **8 agents** ship in v2.0.

### Active SKILLs (6)

| Skill | Responsibility |
|---|---|
| `/start-my-day` | **Picks** Quests + Bounties from Sprint Board into today's Daily Note. Does **not** create tasks. |
| `/close-my-day` | Completion reconciliation · mini-triage daily · Sunday: sprint planning · dispatches Task Sync / Weekly Review / Auto-Link / Galaxy Extractor agents per phase. |
| `/checkpoint` | Save in-progress session state to `session-active.md` (tactical, 1-2h) OR Project file Notes (multi-hour). |
| `/braindump` | Raw thought capture → INBOX note + action items. Capture-only. |
| `/triage` | Interactive routing harness — dispatches Inbox Triage agent for scan; presents results for IPARAG routing. |
| `/consolidate` | Monthly knowledge synthesis — dispatches Knowledge Promoter + Galaxy Extractor agents on approval. |

### Active Agents (8)

| Agent | When dispatched | model_class |
|---|---|---|
| **SARATHI** | Default companion · main session | (session model) |
| **Task Sync** | `/close-my-day` Phase 1 daily + Sunday Phase 6 sprint planning · "sync now" phrase | sonnet |
| **Weekly Review** | Sunday `/close-my-day` Phase 6 | opus |
| **Auto-Link** | Friday/Sunday `/close-my-day` cascade | sonnet |
| **Galaxy Extractor** | `/consolidate` + `/close-my-day` extract candidates + Weekly Review extract candidates | opus |
| **Knowledge Promoter** | `/consolidate` Sunday · ad-hoc | opus |
| **Inbox Triage** | `/triage` Phase 1 | sonnet |
| **Librarian** | Periodic vault-health pass · Friday/Sunday cascade · ad-hoc | sonnet |

**Single creation gate:** Task Sync agent is the ONLY component that creates/modifies Todoist tasks. All other skills + agents capture-only into vault Project files; Task Sync agent later promotes vault Tasks → Todoist.

**State file lifecycle:** `.claude/states/` files are **1-2h scratch only** — never the home for multi-day work. Multi-day work belongs in Project files.

---

## 7. Path Facts

| Surface | Path |
|---|---|
| Vault root | (your vault root — `pwd` after `cd` into the cloned repo) |
| Skills | `.claude/skills/{skill-name}/SKILL.md` |
| Agents | `.claude/agents/{agent-name}/AGENT.md` |
| State | `.claude/states/` (1-2h scratch only) |
| Cache | `.claude/cache/L1-static.md` (this file) |
| Project files | `01 - PROJECTS/{Area}/{NNN}-{kebab}.md` |
| Daily Notes | `00 - INBOX/Daily Notes/YYYY/Mon/YYYY-MM-DD.md` |
| Standards | `02 - AREAS/SADHANA/Standards/` |
| Sync Rules | `02 - AREAS/SADHANA/Todoist Sync Rules.md` |
| Area Playbook | `02 - AREAS/{Area}/{Area} Playbook.md` |
| Area CLAUDE.md | `02 - AREAS/{Area}/CLAUDE.md` |

---

## 8. Area Context (Example-Area template)

> One block per active area. Source: per-area `CLAUDE.md` files. Customize the template below; duplicate it for each area you create.

### Example-Area

- **Mission:** {one-line statement of why this area exists}
- **Knowledge folders:** {e.g., Meetings · 1-on-1s · Decisions · Notes}
- **State file:** `.claude/states/{area}-state.md` (optional — only if the area has session-spanning context)
- **Projects:** `01 - PROJECTS/Example-Area/{NNN}-{name}.md`. Every Initiative = a Project file.
- **Tags:** `#example-area` + subtags as needed (declare in §1 Tag Taxonomy)
- **Vocabulary:** Use Codex theme (§2) unless you opt out for this area
- **Note conventions:** {area-specific — e.g., "Meeting notes need at least one decision or 'no decisions' marker"}

---

## 9. Operating Rhythm (your daily + weekly cadence)

> Source: `02 - AREAS/SADHANA/Operating Rhythm.md` (create on first customization). Edit this section to reflect your actual time blocks.

### Weekday Schedule

**Day range:** `day_start: {{DAY_START}}` · `day_end: {{DAY_END}}`

| Time | Block |
|------|-------|
| {{DAY_START}} | `/start-my-day` |
| ... | ... (customize after first week of use) |
| {{DAY_END}} | `/close-my-day` |

**Weekends:** Fluid. Fixed anchors: `/start-my-day` (morning), `/close-my-day` (evening). Sunday close = real weekly boundary.

### Weekly Rhythm (Mon-Sun)

| Day | Theme |
|-----|-------|
| **Mon** | Week spawn — Sprint live; `/start-my-day` picks Sunday-staged Quests |
| **Tue-Thu** | Deep work / execution |
| **Fri** | Work-week close — `/close-my-day` Friday chain (Auto-Link + Librarian cascade) |
| **Sat** | Fluid — recommended slot for Inbox triage so Sunday planning starts clean |
| **Sun** | Real weekly boundary — `/close-my-day` Sunday chain (Weekly Review + sprint pre-stage + Task Sync) |

**Friday close chain** (via `/close-my-day` Friday detection):

1. Auto-Link agent — wikilink backfill across recent notes
2. Librarian agent — vault health pass
3. Inbox triage — score Impact × Urgency = Priority; route to Sprint Board or Deep dive
4. Sprint check (cap your active Initiatives per area — typical max = 5)

**Sunday close chain** (via `/close-my-day` Sunday detection):

1. **Weekly Review agent** (chained mode) — week-over-week tracking · Galaxy count · Initiative Index status updates across all Playbooks
2. SADHANA Decisions Log harvest — vault-level decisions surfaced this week
3. Sprint Board pre-stage — full next-week pool from `triaged` Initiative Index rows → Todoist Sprint Board (gated on your approval)
4. **Task Sync agent** auto-dispatches — pushes new vault Tasks → Todoist, pulls completions, surfaces orphans + stale (>14 days)
5. Quest pool ready — daily `/start-my-day` picks Mon-Fri

**Capacity discipline:**

- Active Initiatives: small set per area; finish or park before adding new
- Inbox aging: items >2 weeks untriaged → triage attention OR explicit drop
- Define your own non-negotiable blocks (deep work · family · exercise) and protect them
