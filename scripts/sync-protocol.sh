#!/usr/bin/env bash
# Copy each plugin's protocol.md into every agent and skill file that has the
# team-protocol markers, so all teammates and the lead carry the same protocol.
#
#   scripts/sync-protocol.sh          update the files
#   scripts/sync-protocol.sh --check  only report files that are out of date
#                                     (exit code 1 if any are)
#
# Edit claude/<plugin>/protocol.md, never the copies between the markers.
set -euo pipefail

cd "$(dirname "$0")/.."

check=false
[[ "${1:-}" == "--check" ]] && check=true

start='<!-- team-protocol:start -->'
end='<!-- team-protocol:end -->'
stale=0

for proto in claude/*/protocol.md; do
  plugin_dir=$(dirname "$proto")
  for file in "$plugin_dir"/agents/*.md "$plugin_dir"/skills/*/SKILL.md; do
    [[ -f "$file" ]] || continue
    grep -qF "$start" "$file" || continue
    grep -qF "$end" "$file" || { echo "missing end marker: $file" >&2; exit 2; }

    tmp=$(mktemp)
    awk -v start="$start" -v end="$end" -v proto="$proto" '
      $0 == start { print; while ((getline line < proto) > 0) print line; skip = 1; next }
      $0 == end   { skip = 0 }
      !skip       { print }
    ' "$file" > "$tmp"

    if cmp -s "$file" "$tmp"; then
      rm "$tmp"
    elif $check; then
      echo "out of date: $file"
      stale=1
      rm "$tmp"
    else
      mv "$tmp" "$file"
      echo "updated: $file"
    fi
  done
done

if $check && [[ $stale -eq 1 ]]; then
  echo "Run scripts/sync-protocol.sh to update." >&2
  exit 1
fi
