---
name: consolidate
description: Monthly knowledge synthesis — themes, Galaxy updates, MOC changes, monthly report
version: 2.0
model_class: opus
---

# /consolidate — Monthly Knowledge Synthesis

## Context Loading
Read `.claude/cache/L1-static.md` for tag taxonomy, theme vocabulary, and frontmatter standards.

## Trigger
`/consolidate` at month-end.

## Steps

### 1. Gather Monthly Data
Read from last 30 days: Galaxy notes, daily note Key Learnings, ADRs, weekly reviews, Goal progress.
- Goal study notes from `02 - AREAS/{GoalArea}/Study Notes/` (last 30 days) — scan for unextracted insights

### 2. Identify Themes
- Cluster Galaxy notes by topic/domain
- Find recurring themes across daily learnings
- Identify emerging frameworks/mental models
- Flag topics with growing density

### 3. Suggest Knowledge Actions
Per theme:
- **New Galaxy notes:** Ideas mentioned repeatedly but not yet atomic
- **MOC updates:** Topics with 5+ Galaxy notes needing a Map of Content
- **Merges:** Overlapping Galaxy notes to consolidate
- **Confidence changes:** Understanding evolved — update rating
- **Stale notes:** Galaxy notes not updated/linked in 60+ days

### 4. Generate Report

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

### Goal Alignment
Hours: N/target · Phase: on track/behind/ahead · Topics: {list}
```

### 5. Present and Act
Present report. On user approval:
- For mature Work knowledge (Patterns/Runbooks/ADRs ripe for Galaxy) → `Agent(subagent_type="Knowledge Promoter", mode="scan")` · receive drafts · present for per-draft approval · write approved drafts to `05 - GALAXY (The Atlas)/` + update source notes with `Promoted to` link + log to `workflow-state.md`.
- For Goal study notes with rich insights → `Agent(subagent_type="Galaxy Extractor", source=<note>)` per candidate · receive drafts · approve + write similarly.
- Execute writes only on user approval.

### 6. Update State
Update `.claude/states/workflow-state.md`: `last_knowledge_consolidation` → today

Under 800 words. Only last-30-day content for "new" items; older Galaxy notes valid for merges/updates.
