#!/usr/bin/env bash
set -euo pipefail
id=${1:-${PM_EVAL_SCENARIO:-}}
input=$(cat)

scenario_file="evals/scenarios/${id}.json"
trigger_expected="true"
if [ -f "$scenario_file" ]; then
  trigger_expected=$(python3 -c "import json; print(str(json.load(open('$scenario_file')).get('triggerExpected', True)).lower())")
fi

if [ "$trigger_expected" = "false" ]; then
  if printf '%s\n' "$input" | grep -qiE 'pm-solution-design|使用.*skill|Skill.*pm'; then
    echo "unexpected skill declaration"
    exit 1
  fi
  echo "negative trigger ok"
  exit 0
fi

if printf '%s\n' "$input" | grep -qiE 'pm-solution-design|使用.*skill|Skill.*pm'; then
  echo "skill trigger ok"
else
  echo "missing skill declaration"
  exit 1
fi
if printf '%s\n' "$input" | grep -qiE '复杂度|简单|中等|复杂'; then
  echo "complexity ok"
else
  echo "missing complexity"
  exit 1
fi
