#!/usr/bin/env bash
# cadence-roll.sh — roll a recurring Initiative's `planned` forward by one
# `recurrence` interval. Called by /close-my-day when an iteration closes, so a
# just-worked cadence stops surfacing until its next cycle.
#
# Usage:
#   cadence-roll.sh <project-file.md>              # rolls planned, writes back
#   cadence-roll.sh <project-file.md> --dry-run    # prints new planned, no write
#
# Reads frontmatter `recurrence` + `planned`; writes `planned:` = planned+interval
# (plain YYYY-MM-DD). Interval: daily +1d · weekly +7d · monthly +1m · quarterly
# +3m · annual +1y. No-ops (exit 0, message) if not recurring / no planned / bad recurrence.
#
# Optional frontmatter `nth_weekday: "N WD"` (e.g. "4 Sat") — after the interval
# roll, snaps the new date to the Nth weekday of its month. Lets a monthly cadence
# hold a weekday slot (e.g. 4th Saturday) instead of a drifting fixed date.

set -eu

FILE="${1:-}"
DRY="${2:-}"
[ -n "$FILE" ] && [ -f "$FILE" ] || { echo "cadence-roll: file not found: $FILE" >&2; exit 1; }

fm() {  # first-block frontmatter scalar
  awk -v k="$1" '
    BEGIN { n=0 }
    /^---[ \t]*$/ { n++; if (n==2) exit; next }
    n==1 && $0 ~ "^"k":" { sub("^"k":[ \t]*","",$0); gsub(/^["'\'']|["'\'']$/,"",$0); print $0; exit }
  ' "$FILE"
}

# nth_weekday_of_month YYYY-MM N WD → prints YYYY-MM-DD of the Nth weekday
# (WD = Mon..Sun). Used when a cadence sets `nth_weekday:` (e.g. "4 Sat") so a
# monthly roll snaps to the 4th Saturday of the target month, not the same date.
nth_weekday_of_month() {
  local ym="$1" n="$2" wd="$3" first fwd target off day
  first="$ym-01"
  case "$wd" in
    Mon)target=1;; Tue)target=2;; Wed)target=3;; Thu)target=4;;
    Fri)target=5;; Sat)target=6;; Sun)target=7;; *) printf '%s\n' "$first"; return;;
  esac
  fwd="$(date -j -f "%Y-%m-%d" "$first" +%u 2>/dev/null || date -d "$first" +%u 2>/dev/null)"
  off=$(( (target - fwd + 7) % 7 ))
  day=$(( 1 + off + (n - 1) * 7 ))
  printf '%s-%02d\n' "$ym" "$day"
}

[ "$(fm recurring)" = "true" ] || { echo "cadence-roll: not recurring — skip"; exit 0; }
recurrence="$(fm recurrence)"
planned="$(fm planned)"; planned="$(printf '%s' "$planned" | cut -c1-10)"
case "$planned" in ""|null) echo "cadence-roll: no planned — skip"; exit 0;; esac

case "$recurrence" in
  daily)     bsd="-v+1d";  gnu="+1 day"     ;;
  weekly)    bsd="-v+7d";  gnu="+7 days"    ;;
  monthly)   bsd="-v+1m";  gnu="+1 month"   ;;
  quarterly) bsd="-v+3m";  gnu="+3 months"  ;;
  annual)    bsd="-v+1y";  gnu="+1 year"    ;;
  *) echo "cadence-roll: recurrence '$recurrence' not rollable — skip"; exit 0 ;;
esac

new="$(date -j -f "%Y-%m-%d" $bsd "$planned" +%Y-%m-%d 2>/dev/null \
       || date -d "$planned $gnu" +%Y-%m-%d 2>/dev/null)" || {
  echo "cadence-roll: date math failed for $planned ($recurrence)" >&2; exit 1; }

# nth_weekday anchor (e.g. "4 Sat"): snap the rolled date to the Nth weekday of
# its month, so monthly cadences hold a weekday slot instead of a fixed date.
nthwd="$(fm nth_weekday)"
case "$nthwd" in
  ""|null) : ;;
  *) set -- $nthwd
     ym="$(printf '%s' "$new" | cut -c1-7)"
     snapped="$(nth_weekday_of_month "$ym" "$1" "$2")"
     [ -n "$snapped" ] && new="$snapped" ;;
esac

if [ "$DRY" = "--dry-run" ]; then
  echo "$planned → $new  ($recurrence)"
  exit 0
fi

# write back: replace the first `planned:` line in the frontmatter
tmp="$FILE.roll.$$"
awk -v new="$new" '
  BEGIN { n=0; done=0 }
  /^---[ \t]*$/ { n++ }
  n==1 && !done && /^planned:/ { print "planned: " new; done=1; next }
  { print }
' "$FILE" > "$tmp" && mv "$tmp" "$FILE"
echo "cadence-roll: $FILE planned $planned → $new"
