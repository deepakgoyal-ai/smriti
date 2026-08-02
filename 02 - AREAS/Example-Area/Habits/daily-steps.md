---
title: Daily Steps
status: active
area: Example-Area
dimension: 1
phase: maintenance
promoted: 2026-06-01
review_cadence: quarterly
phase_65:
  capture:
    type: number
    source: frontmatter
    key: steps
    prompt_if_missing: true
    low_threshold: 5000
    low_flag: '⚠️ Steps low ({value})'
  miss_rule:
    window_days: 2
    counts_as_miss: below-threshold
    flag: '⚠️ Daily Steps: {miss_count}-day streak break (no day ≥5K)'
tags:
  - area/example
  - type/habit
created: 2026-06-01
updated: 2026-08-01
description: >-
  Worked example of a number-type Phase 6.5 habit — reads the daily-note `steps:`
  frontmatter field nightly, flags same-day lows (<5K) and a 2-day streak break.
---

# Daily Steps

## Why

Worked example of a `type: number` habit. Demonstrates how `/close-my-day` Phase 6.5 reads a daily-note frontmatter field (`steps:`), flags a same-day low, and walks back a short window to catch a streak break. Swap this for a real habit you want to hold.

## Incremental goals

- [x] Ramp-up: 3K → 5K → 8K → 10K
- [x] Maintenance floor: ≥5K daily, target ≥10K
- [ ] Stretch: 12K weekly average

## How it works (operational)

- **Capture:** daily-note `steps:` frontmatter, prompted nightly at `/close-my-day` Phase 6.5 (`prompt_if_missing: true`).
- **Same-day low flag:** a numeric value `<5000` (and `>0`) surfaces `⚠️ Steps low ({value})`.
- **Streak flag:** 2 consecutive days below 5K (empty / non-numeric / `<5000`) → `⚠️ Daily Steps: {N}-day streak break`.
- **Ramp-up clamp:** streak lookback is clamped to `min(window_days, today − promoted)` so a freshly promoted habit can't false-fire.

## Streak history

- [Track started 2026-06-01; populate at review cadence]

## Review

Quarterly.

## Notes / learnings

- Example habit shipped with SMRITI v2.1. The daily-note template already carries `steps` / `energy` / `mood` frontmatter fields, so a number habit keyed to any of them works out of the box.
