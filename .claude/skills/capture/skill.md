---
name: capture
description: "Universal capture router — auto-routes to /braindump with domain detection"
version: 1.0
---

# /capture — Universal Capture Router

## Step 1: Accept Input
If text provided after `/capture`, use it. Otherwise ask "What do you want to capture?"

## Step 2: Auto-Classify Domain
Detect domain from keywords in the input. Customize these to match your `02 - AREAS/` folders:

**SIDDHI** → `/braindump` (domain: siddhi):
- Study, learning, certification, course, project, goal, progress

**Personal** → `/braindump` (domain: personal):
- Health, exercise, family, book — no work/study signals

**SMRITI** → `/braindump` (domain: smriti):
- Vault, plugin, template, skill, agent, Obsidian

**Default** → `/braindump` (domain: general)

## Step 3: Confidence Check
- >= 80%: auto-route with one-line explanation
- < 80%: ask "Which area? ({list your areas})"

## Step 4: Route
Run full `/braindump` with domain pre-set. Never shortcut — always execute the full braindump flow.

## Step 5: Confirm

```
> [!success] FRAGMENT STASHED — routed to {domain}
```

## Rules
- Never lose input — if classification fails, default to `/braindump`
- One question maximum
- Speed over precision — easier to move than lose
