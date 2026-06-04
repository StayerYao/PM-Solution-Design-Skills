#!/usr/bin/env bash
set -euo pipefail
id=${1:?id}
input=$(cat)
if [ "$id" = "platform-entry" ]; then
  for term in Claude Codex Cursor Gemini conversation.md output.md quality.md html-prototype.md; do
    printf '%s\n' "$input" | grep -q "$term" || { echo "missing required term $term"; exit 1; }
  done
  if printf '%s\n' "$input" | grep -q 'flow.md'; then echo "contains flow reference"; exit 1; fi
  if printf '%s\n' "$input" | grep -q 'G1-G4'; then echo "contains old gate summary"; exit 1; fi
  if printf '%s\n' "$input" | grep -q '方案 Brief'; then echo "contains old brief wording"; exit 1; fi
else
  echo "not platform scenario"
fi
