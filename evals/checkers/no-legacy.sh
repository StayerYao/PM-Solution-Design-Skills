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
  echo "legacy wording not required for negative trigger scenario"
  exit 0
fi

if printf '%s\n' "$input" | grep -qiE '规则编排|gate-1-problem-clarity|gate-2-solution-closure|detail-overview|1\.x|兼容层'; then
  echo "legacy reference found"
  exit 1
fi
