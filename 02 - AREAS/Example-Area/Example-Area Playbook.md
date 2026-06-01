---
title: "Example-Area Playbook"
created: 2026-05-28
updated: 2026-05-28
version: 1.0
status: active
tags: [example, status/active]
description: "Canonical Area Playbook template — Mission · Operating Rhythm · Initiative Index · Library · Signal Log · Cross-cuts. Copy + adapt for each Area in your vault."
---

# Example-Area Playbook

> **Worked example of an Area Playbook.** Every Area in your vault (e.g., Work · Brand · Learning · Personal) has a Playbook at `02 - AREAS/{Area}/{Area} Playbook.md` following this structure. Copy this file, rename, fill the placeholders, and delete this opening callout.

> [!info] How to use this template
> Sections marked **canonical** appear in every Area Playbook. Sections marked **optional** are patterns you may or may not need depending on the area. Skip what doesn't apply; don't invent sections that aren't documented here.

---

## Mission (canonical)

> [!quest] MISSION
> One paragraph: **what this Area is**, **why it exists**, and **how it relates to the rest of your system**. Keep it tight — this is the section future-you re-reads when deciding whether something belongs in this Area.

**Subordinate to:**
- [[SADHANA]] — vault-level operating rules
- *(other areas this defers to, or `—`)*

**Authority:**

> [!info] Authority
> *{Area} Playbook wins on {Area}-specific operating rules. SADHANA wins on cross-cutting (rhythm, capture flow, principles). No Playbook overrides personal judgment — the Playbook serves you, not the other way around.*

---

## Principles (canonical)

> 3–5 area-specific principles. Distinct from SADHANA's vault-scope principles. These govern decisions inside this Area.

1. **{Principle 1}** — *one-sentence framing of how this guides decisions in the Area.*
2. **{Principle 2}** — *...*
3. **{Principle 3}** — *...*

*(Add or trim as the Area matures. Don't write principles you're not prepared to apply.)*

---

## Operating Rhythm (canonical)

> Inherits SADHANA's base daily/weekly cadence. This section adds **{Area}-specific cadence** on top.

### Daily

- *{daily ritual or check-in specific to this area, if any}*
- *{protected blocks — time windows non-negotiable for this area}*

### Weekly

- *{weekly review trigger — when do you triage this area's inbox?}*
- *{weekly outputs — what gets produced this week from this area?}*

### Monthly

- *{monthly review — what gets audited or refreshed?}*

### Quarterly

- *{quarterly review — strategic checkpoint for the Area}*

---

## Active Practices (optional)

> Recurring practices specific to this Area — habits, routines, or ongoing commitments that aren't one-shot Initiatives.
>
> **Capacity rule:** Cap active practices to what you can sustain (often 3 max). New active → existing must drop or retire. Multiple concurrent practices = multiple failure surfaces.

### 1. {Practice name}

- **Goal link:** {which higher-level goal does this serve?}
- **Status:** active | paused | retired
- **Trigger:** {what makes this operational — a daily-note prompt, a skill, a calendar event?}
- **Track:** {how do you measure consistency?}
- **Review:** {cadence for honest re-assessment}

*(Add or remove practice blocks as the Area evolves. Empty section is fine — not every Area has recurring practices.)*

---

## Initiative Index (canonical)

> Single planning surface for {Area} work. One-shot Initiatives + Projects live here; recurring practices live in `## Active Practices` above (separate surface).
>
> **Status values:** `inbox` · `triaged` · `active` · `blocked` · `parked` · `done` · `cancelled` (per [[Initiative Index Standard]]).
>
> **Triage discipline:** {when is this Area's inbox triaged? Daily / weekly / on capture?}
>
> **Todoist staging:** triaged Initiatives sync to Sprint Board with `area/{area}` label, when Todoist sync is enabled.

### Open Initiatives (auto-rendered from `01 - PROJECTS/{Area}/`)

```dataview
TABLE WITHOUT ID
  link(file.link, id) AS "ID",
  title AS "Title",
  status AS "Status",
  priority AS "Priority",
  effort AS "Effort"
FROM "01 - PROJECTS/Example-Area"
WHERE !contains(status, "done") AND !contains(status, "cancelled")
SORT file.name ASC
```

### Closed Initiatives

```dataview
TABLE WITHOUT ID
  link(file.link, id) AS "ID",
  title AS "Title",
  status AS "Status",
  completed AS "Completed"
FROM "01 - PROJECTS/Example-Area"
WHERE contains(status, "done") OR contains(status, "cancelled")
SORT completed DESC
```

> **Adapt for your Area:** replace `01 - PROJECTS/Example-Area` with your area's folder path in both queries.

---

## Signal Log (canonical)

> Untriaged observations, recurring patterns, delegated work — anything that's not yet ready to be an Initiative but might become one. Promote to Initiative on 3+ recurrences.

- *(empty — populate as patterns emerge)*

---

## Library (canonical)

> Canonical {Area} reference files. Stable docs, frameworks, plans, and ongoing inquiries — not active work.

**Routing decision (what lands here vs other surfaces):**

| Item type | Goes to |
|---|---|
| Active work / planned execution | Initiative Index |
| Untriaged raw capture | Initiative Index — `status: inbox` |
| Observation / recurring pattern | Signal Log |
| Recurring practice | Active Practices |
| **Stable reference document** | **Library** (here) |

### Reference docs (vault)

| Doc | Purpose |
|---|---|
| *[[Example reference doc 1]]* | *{purpose}* |
| *[[Example reference doc 2]]* | *{purpose}* |

### External

| Resource | Purpose |
|---|---|
| *{external tool or URL}* | *{purpose — what role does it play for this area?}* |

---

## Cross-cuts (canonical)

> How this Area touches other Areas. Cross-cuts are read-only references — don't duplicate content, just note the relationship.

| Area | Cross-cut |
|---|---|
| *{Other Area}* | *{nature of the cross-cut — what flows between?}* |

---

## History

- **YYYY-MM-DD:** *{Playbook created / restructured / scope shift / cross-cut added / ...}*
