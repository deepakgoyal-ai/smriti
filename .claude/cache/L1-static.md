---
name: L1 Static Cache
description: Pre-assembled static context for all SMRITI skills. One Read replaces many.
rebuilt: {{YYYY-MM-DD}}
trigger: Manual rebuild via "rebuild cache" or after major structural changes
---

# L1 Static Cache

> Single-read context for all SMRITI skills. Replaces reading multiple files per invocation.

---

## 1. Tag Taxonomy (valid tags only)

**Domains:** `#siddhi` `#personal` `#smriti`
<!-- Add your own domains: e.g., #work, #learning, #health -->

**Note types** (exactly one per note):
`#note/atomic` `#note/literature` `#note/book` `#note/meeting` `#note/daily` `#note/learning` `#note/weekly-review`

**Status:** `#status/inbox` `#status/active` `#status/done` `#status/archived`

**Topics:** `#topic/pkm` `#topic/ai` `#topic/architecture` `#topic/leadership`
<!-- Add your own topics -->

---

## 2. Theme — The Architect's Codex

> Use this vocabulary in all skill outputs for a consistent voice.

**Vocabulary:**

| Generic | Codex |
|---------|-------|
| Daily note | Session log |
| Tasks/to-dos | Quests |
| Small tasks | Bounties |
| Decisions | Codex entries |
| Issues/bugs | Active threats |
| Meetings | Command feeds |
| Key learnings | Skills unlocked |
| Inbox | Drop zone |
| Galaxy notes | Eternal nodes / Uniques |
| 1:1 meetings | Alliances |
| Top priorities | Active quests |
| Weekly review | Campaign review |
| End of day | Session complete |
| Wins | Victories |
| Study resources | Arsenal |

**Atlas lifecycle:**
`Fragment (stash)` → `Map (commit)` → `Unique (exalt)` → `Atlas (repository)`

**Folder display names:**
00-INBOX = Drop Zone | 01-PROJECTS = Active Campaigns | 02-AREAS = Domains | 03-RESOURCES = The Arsenal | 04-ARCHIVES = The Graveyard | 05-GALAXY = The Atlas

**Callouts (standard Obsidian):**
`[!abstract]` = MISSION BRIEFING | `[!tip]` = ORACLE'S COUNSEL | `[!warning]` = THREAT DETECTED | `[!success]` = SESSION COMPLETE | `[!check]` = SYSTEMS ONLINE | `[!info]` = CODEX ENTRY | `[!quote]` = Daily Intention

---

## 3. Frontmatter Standards

**Required (all notes):** `title` (string) · `created` (YYYY-MM-DD) · `updated` (YYYY-MM-DD) · `tags` (array from taxonomy)

**By type:**

| Type | Extra fields |
|------|-------------|
| `note/atomic` (Galaxy) | `source`, `confidence` (high/med/low), `related` |
| `note/daily` | `date`, `day`, `study_hours`, `topics`, `hands_on` |
| `note/meeting` | `date`, `attendees` |
| Weekly plan | `week`, `phase`, `status`, `target_hours`, `actual_hours`, `confidence` |

**File naming:**
Daily: `YYYY-MM-DD.md` | Galaxy: `Assertion title.md` | Weekly: `Week-NN.md` | MOC: `MOC - Topic.md`

---

## 4. Todoist IDs (Optional)

> Fill these in after running `setup.sh`, or configure manually.

**Projects:**
| Project | ID |
|---------|-----|
| Personal | `{{TODOIST_PERSONAL_ID}}` |
| SIDDHI | `{{TODOIST_SIDDHI_ID}}` |
| SMRITI | `{{TODOIST_SMRITI_ID}}` |

**Task format:** `- [ ] Action <!-- tid:TODOIST_TASK_ID -->`

---

## 5. Sync Scope (if using Todoist)

**Always sync:** Daily Notes, SIDDHI/{Weekly Plans, Session Notes}
**Never sync:** INBOX root, PROJECTS, RESOURCES, ARCHIVES, GALAXY, x Extra, .claude

---

## 6. Weekday Schedule (Optional)

> Define your daily rhythm here. Skills like `/start-my-day` use this to pre-fill the Session Log.
> Session Log time range is generated from `day_start` to `day_end`.

**Day range:** `day_start: {{DAY_START}}` · `day_end: {{DAY_END}}`

| Time | Planned |
|------|---------|
| {{DAY_START}} | `/start-my-day` |
| ... | ... |
| {{DAY_END}} | `/close-my-day` |

**Weekends:** Fluid. Only fixed: `/start-my-day` (morning), `/close-my-day` (evening).
