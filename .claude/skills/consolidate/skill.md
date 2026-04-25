---
name: consolidate
description: "Monthly knowledge synthesis — themes, Galaxy updates, MOC changes"
version: 1.0
---

# /consolidate

> Monthly synthesis. Finds themes, suggests Galaxy actions, generates knowledge report.

---

## 1. Load Context

Read `.claude/cache/L1-static.md` for tag taxonomy and frontmatter standards.

---

## 2. Gather Monthly Data

Read from last 30 days: Galaxy notes, daily note learnings, weekly reviews, SIDDHI progress.

---

## 3. Identify Themes

- Cluster Galaxy notes by topic/domain
- Find recurring themes across daily learnings
- Identify emerging frameworks/mental models
- Flag topics with growing density

---

## 4. Suggest Knowledge Actions

Per theme:
- **New Galaxy notes:** Ideas mentioned repeatedly but not yet atomic
- **MOC updates:** Topics with 5+ Galaxy notes needing a Map of Content
- **Merges:** Overlapping Galaxy notes to consolidate
- **Confidence changes:** Understanding evolved — update rating
- **Stale notes:** Galaxy notes not updated/linked in 60+ days

---

## 5. Generate Report

```markdown
## Knowledge Report — YYYY-MM

### Growth
Galaxy created: N · updated: N · connections added: N · MOCs updated: N

### Themes
1. {theme} — N notes, key insight
2. {theme} — N notes, key insight

### Suggested Actions
- [ ] Create Galaxy: "{title}"
- [ ] Update MOC: "{moc}"
- [ ] Merge: "{note1}" + "{note2}"
- [ ] Review confidence: "{note}"

### SIDDHI Alignment
Hours: N/target · Status: on track/behind/ahead
```

---

## 6. Present and Act

Present report. Suggest `/promote` for mature knowledge, `/extract` for rich notes not yet in Galaxy. Execute on approval only.

---

## 7. Update State

Update `.claude/states/workflow-state.md`: `last_knowledge_consolidation` → today

---

## Rules

- Under 800 words
- Only last-30-day content for "new" items; older Galaxy notes valid for merges/updates
