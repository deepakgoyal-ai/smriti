# `.claude/scripts/`

Helper scripts shipped with SMRITI. All are **skill-invoked** (run by `/start-my-day` and `/close-my-day`) or runnable standalone. Pure local bash + `date` math — **no network, no cron**. Each self-locates the vault as `../..` relative to its own path, so they work from any clone location.

## Setup

Make them executable once after cloning (also covered in `SETUP.md`):

```bash
chmod +x "<vault>/.claude/scripts/"*.sh
```

The statusline additionally needs a user-global `~/.claude/settings.json` `statusLine` entry — see `SETUP.md` Step 7.5.

## Scripts

| Script | Purpose | Invoked by |
|---|---|---|
| `cadence-scan.sh` | Globs `01 - PROJECTS/**` for `recurring: true` Initiatives and emits any where `planned <= today`. `--text` for human output, default JSON. | `/start-my-day` Phase 2.6 · `/close-my-day` Phase 1 (evening nudge) |
| `cadence-roll.sh` | Rolls one Initiative's `planned` forward by one `recurrence` interval (`daily/weekly/monthly/quarterly/annual`); honors optional `nth_weekday: "N WD"`. `--dry-run` prints without writing. | `/close-my-day` Phase 6 (on iteration completion) |
| `statusline-cache.sh` | Precomputes the slow parts of the HUD (per-area project counts auto-derived from `01 - PROJECTS/<Area>/`, today's Quests/Bounties, weekly rollup) into `.claude/cache/statusline-state`. | `/start-my-day` · `/close-my-day` (both ends) |
| `smriti-statusline.sh` | Renders the 5-row live HUD from stdin session JSON + the precomputed cache. Zero folder scanning per render. | Claude Code `statusLine` hook |

## Path & config assumptions

- **Vault root** = two levels up from `.claude/scripts/`. Override with the `SMRITI_VAULT` env var if you relocate the scripts.
- **No hardcoded personal paths, area names, or Todoist IDs.** Areas are derived from your `01 - PROJECTS/` sub-folders at runtime.
- `smriti-statusline.sh` location label: set `SMRITI_HUD_PLACE="🌍 YOUR CITY"` (env) or edit the `HUD_PLACE` default at the top.
- **Todoist is optional.** Cadence + habit + today's Quests/Bounties work purely from vault files. The statusline's weekly Mo–Su calendar row is populated by `/start-my-day` · `/close-my-day` only when Todoist is configured; otherwise it shows `·/·` and everything else renders normally.

## Generated files (git-ignored)

`.claude/cache/statusline-state` and `.claude/cache/todoist-week-state` are runtime caches rebuilt on every `/start-my-day` and `/close-my-day` — not tracked in git.
