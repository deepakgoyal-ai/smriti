---
id: example-001
title: "Migrate notes from old tool into SMRITI"
description: "Worked example demonstrating the canonical 18-field frontmatter, Epic / Task / Sub Task hierarchy, and Dataview inline-field convention."
complexity: full
status: triaged
priority: P2
effort: 4h
todoist_sync: true
recurring: false
recurrence:
iteration:
retired:
planned: 2026-06-15
completed:
tags:
  - example
  - area/example
  - type/build
  - context/light
  - project/example-001
created: 2026-05-28
updated: 2026-05-28
legacy:
---

# Migrate notes from old tool into SMRITI

> Worked example of a `complexity: full` Project file. Demonstrates Epic / Task / Sub Task hierarchy, Dataview inline-fields, and the visual conventions from [[Project Template]]. Swap the title/scope for a real Initiative when you start using the template.

---

## ⚙️ Quick Edit

> Edit constrained fields below. Changes write back to frontmatter.

| Planning       |                                                                                                                                                                | Sprint           |                                                                                                                          | Schedule      |                           |
| :------------- | :------------------------------------------------------------------------------------------------------------------------------------------------------------- | :--------------- | :----------------------------------------------------------------------------------------------------------------------- | :------------ | :------------------------ |
| **Status**     | `INPUT[inlineSelect(option(inbox), option(triaged), option(active), option(blocked), option(review), option(parked), option(done), option(cancelled)):status]` | **Todoist sync** | `INPUT[toggle:todoist_sync]`                                                                                             | **Planned**   | `INPUT[date:planned]`     |
| **Priority**   | `INPUT[inlineSelect(option(P1), option(P2), option(P3), option(P4)):priority]`                                                                                 | **Recurring**    | `INPUT[toggle:recurring]`                                                                                                | **Completed** | `INPUT[date:completed]`   |
| **Complexity** | `INPUT[inlineSelect(option(simple), option(full)):complexity]`                                                                                                 | **Recurrence**   | `INPUT[inlineSelect(option(daily), option(weekly), option(monthly), option(quarterly), option(annual)):recurrence]`      | **Retired**   | `INPUT[date:retired]`     |
| **Effort**     | `INPUT[inlineSelect(option(15m), option(30m), option(1h), option(2h), option(4h), option(half-day), option(full-day)):effort]`                                 | **Iteration**    | `INPUT[number:iteration]`                                                                                                | —             | —                         |

---

## Goal

Move existing notes from a previous tool (Notion, Apple Notes, Bear, etc.) into the SMRITI IPARAG structure with frontmatter and tags applied — so AI retrieval and Dataview queries work end-to-end.

## Why

Without migration, the starter vault stays empty and the AI surfaces (companion morning brief, weekly review, Galaxy connections) have nothing to work with. The friction is one-time but blocks every downstream benefit.

## Acceptance / Definition of Done

- [ ] All notes from old tool exported to a working directory
- [ ] Notes triaged into IPARAG folders (`00 - INBOX` for unknown, area folders for the rest)
- [ ] 5-field minimum frontmatter applied to every migrated note
- [ ] Tags assigned from the closed taxonomy ([[Tag Taxonomy]])
- [ ] At least 3 candidate Galaxy notes identified for promotion

## Dependencies

- **Reads:** [[Frontmatter Standards]] · [[Tag Taxonomy]]
- **Writes:** notes across all five IPARAG folders
- **Blocked by:** —
- **Blocks:** First weekly review (needs content to review)
- **Cross-cuts:** Galaxy promotion workflow (post-migration)

## Risks

- **Frontmatter drift:** rushing through hundreds of notes leads to inconsistent fields. Mitigation: batch by note type; apply a template script.
- **Tag explosion:** old tools often allow freeform tags. Mitigation: map old tags → taxonomy slots in advance; drop ones that don't map.

## Open Questions

- Do legacy attachments (PDFs, images) come along, or get re-uploaded?
- Old timestamps: preserve as `created`, or use migration date?

---

## 📚 Epics

> Project complexity: full. Epics are vault-only logical groupings (do NOT sync to Todoist). Tasks under each Epic sync individually with `project/example-001` label.

### Epic 1 — Export and stage

> [!info] Epic 1 metadata
> **Status:** triaged · **Effort sum:** ~1h · **Why:** Get raw content out of the old tool into a known working state before any reshape work.

**Acceptance:** All notes exported as Markdown into a single working directory; image/attachment references resolve.

#### Tasks

- [ ] **T1.1: Export notes from old tool to Markdown**
    - **Priority::** P2
    - **Effort::** 30m
    - **Planned::** 2026-06-15
    - **Completed::** —
    - **Tags::** area/example · type/build · project/example-001

    **Why:** Most tools have a Markdown export; this is the cleanest source for migration.

    **Acceptance:** A working directory contains `.md` files for every note in the old tool, with attachments in a sibling folder.

    **Approach:**
    1. Identify the export option in your old tool (10m)
    2. Run export to a working directory outside the vault (10m)
    3. Spot-check 5 files for formatting fidelity (10m)

- [ ] **T1.2: Audit export for formatting issues**
    - **Priority::** P3
    - **Effort::** 30m
    - **Planned::** 2026-06-15
    - **Completed::** —
    - **Tags::** area/example · type/review · project/example-001

    **Why:** Some exports mangle headers, lose links, or duplicate attachments. Catching this early saves rework.

    **Acceptance:** A short report of issues found (broken links, mangled headers, missing attachments) with a fix plan per category.

---

### Epic 2 — Triage into IPARAG

> [!info] Epic 2 metadata
> **Status:** triaged · **Effort sum:** ~2h · **Blocked by:** Epic 1 · **Why:** Without IPARAG placement, AI retrieval has no spatial signal to use.

**Acceptance:** Every migrated note lives in `00 - INBOX/`, `01 - PROJECTS/{area}/`, `02 - AREAS/{area}/`, `03 - RESOURCES/`, `04 - ARCHIVES/`, or `05 - GALAXY (The Atlas)/`.

#### Tasks

- [ ] **T2.1: Decide area mapping from old tool's structure**
    - **Priority::** P2
    - **Effort::** 30m
    - **Planned::** 2026-06-16
    - **Completed::** —
    - **Tags::** area/example · type/decision · project/example-001

    **Why:** Old tools usually have folders/tags that don't cleanly map to IPARAG. Pre-deciding the mapping avoids per-note decisions.

    **Acceptance:** A short mapping table: `{old folder/tag} → {IPARAG folder + area}`. Unmapped items default to `00 - INBOX`.

- [ ] **T2.2: Bulk-move notes per the mapping**
    - **Priority::** P3
    - **Effort::** 1h
    - **Planned::** 2026-06-16
    - **Completed::** —
    - **Tags::** area/example · type/build · project/example-001

    **Why:** With the mapping locked, the move is mechanical.

    **Acceptance:** Working directory is empty; every file is now under the vault's IPARAG folders.

    - [ ] Sub Task 2.2.1: Move Project-like notes to `01 - PROJECTS/{area}/`
        - **Effort::** 20m
        - **Planned::** 2026-06-16
    - [ ] Sub Task 2.2.2: Move reference/library notes to `03 - RESOURCES/`
        - **Effort::** 20m
        - **Planned::** 2026-06-16
    - [ ] Sub Task 2.2.3: Send remainder to `00 - INBOX/` for later triage
        - **Effort::** 20m
        - **Planned::** 2026-06-16

- [ ] **T2.3: Apply frontmatter + tags**
    - **Priority::** P3
    - **Effort::** 30m
    - **Planned::** 2026-06-17
    - **Completed::** —
    - **Tags::** area/example · type/build · project/example-001

    **Why:** Without the 5-field minimum and taxonomy tags, AI retrieval and Dataview queries miss these notes.

    **Acceptance:** Every migrated note has `title`, `description`, `created`, `updated`, and at least one taxonomy tag. Spot-check 10 random notes to confirm.

---

### Epic 3 — Surface Galaxy candidates

> [!info] Epic 3 metadata
> **Status:** triaged · **Effort sum:** ~1h · **Blocked by:** Epic 2 · **Why:** Migration is the natural moment to spot atomic ideas worth promoting to permanent notes.

**Acceptance:** At least 3 notes flagged as Galaxy candidates with rationale; ready for promotion via `Knowledge Promoter` agent.

#### Tasks

- [ ] **T3.1: Scan migrated notes for assertion-style ideas**
    - **Priority::** P3
    - **Effort::** 30m
    - **Planned::** 2026-06-18
    - **Completed::** —
    - **Tags::** area/example · type/discovery · project/example-001

    **Why:** Galaxy notes are one-idea, assertion-titled atomic units. Migration surfaces existing seeds.

    **Acceptance:** A short list of 5-10 candidates with proposed assertion-style titles.

- [ ] **T3.2: Promote top 3 to Galaxy via Knowledge Promoter**
    - **Priority::** P3
    - **Effort::** 30m
    - **Planned::** 2026-06-19
    - **Completed::** —
    - **Tags::** area/example · type/write · project/example-001

    **Why:** Better to ship 3 polished Galaxy notes than a long candidate list.

    **Acceptance:** 3 atomic notes live in `05 - GALAXY (The Atlas)/` with frontmatter, source link, and at least one outgoing wikilink.

---

## Linked

```dataview
LIST FROM ""
WHERE contains(file.outlinks, this.file.link)
LIMIT 10
```

*(Auto-renders backlinks. Empty until other notes link here.)*

## History

- **2026-05-28:** Created as worked example for the Project Template canonical sample. Demonstrates `complexity: full` shape with 3 Epics, 7 Tasks, and 3 Sub Tasks.
