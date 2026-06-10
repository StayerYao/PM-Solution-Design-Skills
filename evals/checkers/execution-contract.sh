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
  echo "execution contract not required for negative trigger scenario"
  exit 0
fi

printf '%s\n' "$input" | grep -qiE '验收标准|关键测试场景|P0|P1' || { echo "missing execution contract"; exit 1; }
if printf '%s\n' "$input" | awk '/验收标准/{flag=1} /^#/{if(flag&&$0 !~ /验收标准/) flag=0} flag{print}' | grep -qiE '体验好|快速|方便|高效|流畅|友好'; then
  echo "subjective acceptance"
  exit 1
fi
