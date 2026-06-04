#!/usr/bin/env bash
set -euo pipefail
id=${1:?id}
input=$(cat)
if [ "$id" = "platform-entry" ]; then
  for term in Claude Codex conversation.md output.md quality.md html-prototype.md; do
    printf '%s\n' "$input" | grep -q "$term" || { echo "missing required term $term"; exit 1; }
  done
  if printf '%s\n' "$input" | grep -qiE 'Cursor|Gemini|flow\.md|G1-G4|方案 Brief|门禁'; then echo "contains unsupported or legacy platform wording"; exit 1; fi
else
  echo "not platform scenario"
fi
