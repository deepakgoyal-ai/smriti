#!/usr/bin/env bash
# cadence-scan.sh — surfaces due/overdue recurring-Initiative cadences.
# Pure bash + date-math, no network. Self-locating (lives in <vault>/.claude/scripts/).
#
# Globs "01 - PROJECTS/**" for `recurring: true` Initiatives, reads frontmatter,
# and emits any where `planned <= today`. The Initiative's `planned` field is the
# cadence trigger; /close-my-day rolls it +1 interval on iteration close.
#
# Usage:
#   cadence-scan.sh            # JSON (default) — for /start-my-day
#   cadence-scan.sh --text     # human-readable, for standalone runs / testing
#
# Skips: status cancelled|done|parked · retired set · recurrence not a date-cadence
#        (only daily|weekly|monthly|quarterly|annual roll; anything else is ignored)
#        · planned empty/null.

set -eu

# ---- self-locate vault (script lives in <vault>/.claude/scripts/) -----------
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
VAULT="$(cd "$SCRIPT_DIR/../.." && pwd)"
PROJECTS="$VAULT/01 - PROJECTS"

MODE="json"
[ "${1:-}" = "--text" ] && MODE="text"

TODAY="$(date +%Y-%m-%d)"

# epoch for a YYYY-MM-DD date, pinned to MIDNIGHT (BSD fills missing time with
# the current clock → fractional-day drift → off-by-one; pin 00:00:00 to avoid).
to_epoch() {
  date -j -f "%Y-%m-%d %H:%M:%S" "$1 00:00:00" +%s 2>/dev/null || date -d "$1 00:00:00" +%s 2>/dev/null
}
today_epoch="$(to_epoch "$TODAY")"

# read a first-block frontmatter scalar: fm <file> <key>
fm() {
  awk -v k="$2" '
    BEGIN { n=0 }
    /^---[ \t]*$/ { n++; if (n==2) exit; next }
    n==1 {
      if ($0 ~ "^"k":") {
        sub("^"k":[ \t]*", "", $0)
        gsub(/^["'\'']|["'\'']$/, "", $0)
        print $0; exit
      }
    }
  ' "$1"
}

# json-escape a string (backslash, doublequote)
jesc() { printf '%s' "$1" | sed 's/\\/\\\\/g; s/"/\\"/g'; }

rows=""
count=0

while IFS= read -r f; do
  [ "$(fm "$f" recurring)" = "true" ] || continue
  case "$(fm "$f" status)" in cancelled|done|parked) continue;; esac
  retired="$(fm "$f" retired)"
  case "$retired" in ""|null|"~") ;; *) continue;; esac
  recurrence="$(fm "$f" recurrence)"
  case "$recurrence" in daily|weekly|monthly|quarterly|annual) ;; *) continue;; esac
  planned="$(fm "$f" planned)"; planned="$(printf '%s' "$planned" | cut -c1-10)"
  case "$planned" in ""|null) continue;; esac
  p_epoch="$(to_epoch "$planned")" || continue
  [ -n "${p_epoch:-}" ] || continue
  [ "$p_epoch" -le "$today_epoch" ] || continue

  days=$(( (today_epoch - p_epoch) / 86400 ))
  id="$(fm "$f" id)"; title="$(fm "$f" title)"; auto="$(fm "$f" auto_scaffold)"
  case "$auto" in true) auto="true";; *) auto="false";; esac
  count=$((count + 1))

  if [ "$MODE" = "text" ]; then
    printf '  ⏱️  %-14s %-10s planned %s (%dd over) · %s\n' \
      "$id" "$recurrence" "$planned" "$days" "$title"
  else
    row="{\"id\":\"$(jesc "$id")\",\"title\":\"$(jesc "$title")\",\"recurrence\":\"$recurrence\",\"planned\":\"$planned\",\"days_over\":$days,\"auto_scaffold\":$auto}"
    if [ -z "$rows" ]; then rows="$row"; else rows="$rows,$row"; fi
  fi
done < <(find "$PROJECTS" -name '*.md' -type f)

if [ "$MODE" = "text" ]; then
  [ "$count" -eq 0 ] && echo "  ✓ No cadences due."
  echo ""
  echo "  ($count due · scanned $TODAY)"
else
  printf '{"generated":"%s","count":%d,"overdue":[%s]}\n' "$TODAY" "$count" "$rows"
fi
