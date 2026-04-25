---
name: promote
description: "Promote mature knowledge from Areas to permanent Galaxy notes."
version: 1.0
---

# /promote

> Area → Galaxy knowledge promotion. Extracts principles from mature work.

---

## 1. Load Context

Read `.claude/cache/L1-static.md` for tag taxonomy and frontmatter standards.

---

## 2. Scan for Candidates

Scan `02 - AREAS/` for notes with reusable insights:
- **Patterns:** recurring observations with 2+ instances
- **Decisions:** accepted decisions with observed consequences
- **Learnings:** session notes with strong assertions

---

## 3. Check Duplicates

Search `05 - GALAXY (The Atlas)/` for existing notes on same concept. If duplicate: suggest update. If related: plan links.

---

## 4. Synthesize Galaxy Notes

For each candidate:
1. **Extract the principle** — not the procedure
2. **Write assertion-style title** — a claim, not a label
3. **Write 3-5 sentences** synthesizing the insight. Reference source as evidence.
4. **Frontmatter:** `title`, `created`, `updated`, `tags: [note/atomic, {topic}]`, `source: "[[source]]"`, `confidence: high`, `related: []`
5. **Add 2+ wikilinks** to existing Galaxy notes
6. **Assign to relevant MOC**

---

## 5. Present for Approval

Show each: source note, proposed title, preview content, suggested links. Ask: approve / modify / skip.

---

## 6. Create and Update

On approval:
1. Create in `05 - GALAXY (The Atlas)/`
2. Update source note — add "Promoted to [[Galaxy note]]"
3. Update relevant MOC

---

## 7. Update State

Log in `.claude/states/workflow-state.md` under `Promotions`. Update `last_promote` → today.

---

## Rules

- Never auto-promote — always present for approval
- One source note → one Galaxy note (atomic)
- Galaxy note = SYNTHESIS, not copy
- Skip context-specific details that don't generalize
