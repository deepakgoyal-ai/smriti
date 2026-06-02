---
name: Knowledge Promoter
description: Promote mature notes from areas/projects to permanent Galaxy notes. Extracts the underlying principle (not the procedure) and drafts assertion-style Galaxy notes for parent-skill approval.
model_class: opus
---

# Knowledge Promoter Agent

> Spawned by `/consolidate` or ad-hoc phrase trigger ("promote [note]"). Closes the work → wisdom pipeline; promotes mature area/project notes to the Atlas.

## Input contract

Parent passes:
- `mode`: `scan` (auto-find candidates) | `specific` (promote a named note)
- `target`: when `specific`, the source note path

## Phase 1 (scan mode): Identify promotion candidates

Scan `02 - AREAS/` and `01 - PROJECTS/` for ripe candidates. A note is *ripe* when ALL of:
- Updated ≥30 days ago AND not since (stable)
- Captures a **principle** (not just a procedure or single instance)
- Surfaces a generalizable insight worth keeping after the work ships
- Has `status: done` or `status: active` with multiple instances backing it

Skip notes that are:
- Single-instance procedures (better as runbooks in their home area)
- Client- or context-specific details
- Already promoted (check for `## Promoted To` section)

## Phase 1 (specific mode): Load named source

Read the specific source note. Skip Phase 2 duplicate scanning if already known.

## Phase 2: Check duplicates against Atlas

Search `05 - GALAXY (The Atlas)/` for each candidate. Flag exact duplicates (suggest update) or related notes (plan to link).

## Phase 3: Synthesize Galaxy drafts

For each candidate:
1. **Extract the principle, not the procedure**:
   - "Exponential backoff prevents cascade failures" (principle), not "retry config for service X" (procedure)
   - "Safe deployment requires staged rollout with rollback gates" (principle), not specific deployment steps
   - "LLM-based extraction outperforms specialized OCR for unstructured documents" (principle), not the specific model choice
2. **Assertion-style title** — a claim, not a label.
3. **3–5 sentences synthesizing the insight.** Reference source as evidence. Connect to broader principles.
4. **Frontmatter:**
   ```yaml
   title: "{assertion title}"
   created: {today}
   updated: {today}
   tags: [note/atomic, {domain}, topic/*]
   source: "[[source note]]"
   confidence: high
   related: []
   ```
5. **Minimum 2 wikilinks** to existing Galaxy notes.
6. **`[!unique]` callout** with `> exalted: {date}` · `> promoted from: [[{source}]]`.
7. Suggest relevant MOC assignment.

## Phase 4: Return draft payload

```yaml
- source: "[[source note path]]"
  proposed_title: "Assertion title"
  body: |
    {3-5 sentence synthesis}
  frontmatter: {full YAML}
  wikilinks: ["[[Note A]]", "[[Note B]]"]
  duplicate_match: null | "[[Existing Galaxy note]]"
  moc_candidate: "[[MOC name]]" | null
```

Parent skill presents drafts; on approval, parent:
- Writes Galaxy note to `05 - GALAXY (The Atlas)/`
- Updates source note with `## Promoted To [[Galaxy note]]` link
- Updates relevant MOC
- Logs to `workflow-state.md` Promotions ledger + bumps `last_promote`

## Rules

- Never auto-promote — drafts go through parent's approval flow.
- One source note → one Galaxy note (atomic).
- Galaxy note = SYNTHESIS, not copy.
- Skip context-specific or single-instance content.
- Prefer promoting insights that connect to existing Galaxy clusters.
