---
title: "Permissions Standard"
description: "Claude Code permission management framework — 3-question pre-add gate, anti-pattern list, cooling-off rule, and known harness limitations that no allow-rule tuning can fully solve."
created: 2026-05-16
updated: 2026-05-16
tags: [smriti, sadhana]
---

# Permissions Standard

> Governs how new entries get added to `.claude/settings.local.json` — prevents reactive bypasses under frustration.

## 1. 3-Question Pre-Add Gate

Before adding ANY new rule to the `allow` list, answer all three:

| # | Question | Pass condition |
|---|---|---|
| **1. Scoped?** | Is the path/command narrow, or is it a wildcard? | Specific paths preferred; wildcards only if the use case genuinely spans many sibling locations |
| **2. Understood?** | Can I explain why this rule exists in one sentence? | Yes — including the specific skill/workflow that needs it |
| **3. Non-bypassing?** | Does this rule undermine the deny list or grant credential access? | No — does NOT touch `.ssh`/`.aws`/`.azure`/`.kube`/`.gnupg`/credentials/Keychain/blanket `Bash(*)`/blanket `/bin/bash` |

**If any answer is "no" or "unclear":** DO NOT add. Use the cooling-off template (§4) instead.

## 2. Anti-Pattern List (forbidden permission additions)

Never add these — they defeat the security model:

| Pattern | Why forbidden |
|---|---|
| `Bash(*)` blanket | Grants arbitrary shell — defeats entire deny list |
| `Bash(/bin/bash *)` / `Bash(sh *)` / `Bash(zsh *)` | Same — wrapper around arbitrary shell |
| `Read(**)` / `Edit(**)` / `Write(**)` blanket | Grants vault-wide AND system-wide access |
| `Bash(sudo *)` | Privilege escalation |
| `Read(**/.ssh/**)` / `Read(**/.aws/**)` etc. | Credential extraction (already in deny — never override) |
| `Read(**/.env*)` / `Read(**/credentials.json)` | Same — never override |
| `Bash(curl *)` / `Bash(wget *)` | Network egress shell — exfiltration vector (network is for WebFetch only) |
| `Bash(eval *)` / `Bash(source *)` | Indirect shell execution |
| Permission additions during frustration ("Claude kept asking, so I allowed X") | See cooling-off rule §4 |
| Permissions outside vault + code paths without explicit justification | Scope creep |

## 3. Anti-Pattern: Frustration-Driven Additions

The strongest threat vector isn't external — it's *you, frustrated by repeated prompts, adding a blanket rule to make Claude shut up*.

**Symptoms:** "Just allow Bash(*) for now" · "I'll tighten it later" · "It's just for this session" · adding wildcards to skip 3 prompts.

**Why dangerous:** "Later" doesn't come · wildcards persist · the rule that silenced 3 prompts will also silence 30 future malicious ones.

**Cure:** §4 cooling-off rule.

## 4. Cooling-Off Rule + Pending Review Template

When you feel the urge to add a permission under frustration:

1. **Don't add it now.** Open `.claude/states/permissions-pending-review.md` (template below).
2. **Capture the proposed rule + the trigger** (which skill / what prompt was nagging).
3. **Review at next session start** with a clear head — apply the 3-question gate.
4. **Either add it (if it passes) OR drop the proposal** (if it doesn't).

**Template** at `.claude/states/permissions-pending-review.md`:

```markdown
---
name: permissions-pending-review
description: Cooling-off queue for permission additions proposed during frustration. Review at next session start before applying.
updated: YYYY-MM-DD
---

# Permissions Pending Review

## Format
- date: YYYY-MM-DD
- proposed_rule: "Bash(xyz *)"
- trigger: "Skill X kept prompting for Bash(xyz somecommand). Skill ran 5x today."
- gate_check:
  - scoped: yes / no
  - understood: yes / no
  - non-bypassing: yes / no
- verdict: PENDING | ADD | DROP | TIGHTEN-TO ({alt rule})

## Queue

(empty — populated when frustration kicks in)
```

## 5. Known Harness Limitations (CRITICAL — read this when tuning rules)

> These are NOT bugs in your `settings.local.json` — they're Claude Code harness behaviors that no allow-rule tuning can fully solve.

| Limitation | Symptom | Workaround |
|---|---|---|
| **Sub-agents re-prompt** | Dispatching an Agent for bulk work re-prompts for permissions even though parent session has them allowed | Do bulk file operations in main thread, not sub-agent |
| **Bash patterns don't match shell variants** | `Bash(uv run *)` allowed; `Bash(cd ~/foo && uv run *)` re-prompts (compound command) | Avoid compound shell commands; use absolute paths instead of `cd` |
| **Self-modification block** | Tightening rules in `settings.local.json` via Claude is denied as "self-modification" — even when objectively narrower | Manual edit by user OR use `/update-config` skill in a fresh session |
| **State-file writes re-prompt** | `Write` on `.claude/states/*.md` re-prompts despite vault Edit/Write allows | Auto mode bypasses; OR consolidate state writes into fewer ops |
| **Glob mismatch with hooks** | Hook commands that write to vault via shell don't match Write/Edit allows | Hooks run in shell — bound by Bash allow rules, not Write |
| **Skill chain prompts** | One skill calling another skill re-validates permissions per skill | Cap skill chain depth; prefer single-skill multi-phase |

**Operational reality:** Until the harness improves, **auto mode is an accepted operational state** for everyday work. The deny list + cooling-off rule + 3-question gate carry the security weight when auto mode silences prompts.

## 6. Monthly Review

- **Cadence:** Last Sunday close of each month.
- **What:** Diff `settings.local.json` allow list vs last month's; count permissions added; flag any anti-pattern violations.
- **Drift trigger:** >3 permissions added in a month without cooling-off entries = review session for the framework itself.

## 7. Authoring Checklist (when adding a new permission)

- [ ] Gate Q1 passed (scoped)
- [ ] Gate Q2 passed (understood + 1-line rationale)
- [ ] Gate Q3 passed (non-bypassing)
- [ ] No anti-pattern (§2 + §3) involved
- [ ] If added under frustration → cooling-off applied first (§4)
- [ ] Rule documented inline in `settings.local.json` (comment near the entry, or in this Standard's notes)
