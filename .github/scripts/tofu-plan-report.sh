#!/usr/bin/env bash
set -euo pipefail

log=$1
status=$2

summary=$(grep -E '^(Plan:|Changes to Outputs:|No changes\.)' "$log" | tail -n 1 || true)

case $status in
  0) title="✅ Tofu plan: no changes" ;;
  2)
    if [[ $summary == Plan:* ]]; then
      summary=${summary#Plan: }
      title="📝 Tofu plan: ${summary%.}"
    else
      title="📝 Tofu plan: output changes only"
    fi
    if grep -qE '[1-9][0-9]* to destroy' <<< "$summary"; then
      title="⚠️ ${title#📝 } (destroys resources)"
    fi
    ;;
  *) title="❌ Tofu plan failed (exit code $status)" ;;
esac

output=$(grep -vE ': (Refreshing state\.\.\.|Reading\.\.\.|Read complete after)' "$log" \
  | sed -E 's/^( +)([-+~]) /\2\1 /' || true)

max=60000
if [ "${#output}" -gt "$max" ]; then
  output="... (truncated, see full log in the workflow run)
${output: -$max}"
fi

echo "### $title"
echo
line="\`tofu plan\`"
[ -n "${SHA:-}" ] && line+=" against commit \`${SHA:0:7}\`"
[ -n "${RUN_URL:-}" ] && line+=" · [workflow run]($RUN_URL)"
echo "$line"
echo
echo '<details><summary>Output</summary>'
echo
echo '````diff'
printf '%s\n' "$output"
echo '````'
echo
echo '</details>'
