#!/usr/bin/env bash
set -euo pipefail
id=${1:?id}
input=$(cat)
scenario_file="evals/scenarios/${id}.json"
trigger_expected="true"
if [ -f "$scenario_file" ]; then
  trigger_expected=$(python3 -c "import json; print(str(json.load(open('$scenario_file')).get('triggerExpected', True)).lower())")
fi

if [ "$trigger_expected" = "false" ]; then
  echo "flow gate output wording not required for negative trigger scenario"
  exit 0
fi

case "$id" in
  fuzzy-g1-stop)
    printf '%s\n' "$input" | grep -qiE '待确认|需要.*确认|关键.*确认|不适合.*交付研发|先.*确认' || { echo "missing natural stop wording"; exit 1; }
    if printf '%s\n' "$input" | grep -qiE '最终 PRD 已完成|完整 PRD 已完成|G1|G2|G3|G4|门禁'; then echo "contains legacy gate wording"; exit 1; fi
    ;;
  direct-draft)
    printf '%s\n' "$input" | grep -qiE '快速草稿|草稿' || { echo "missing draft wording"; exit 1; }
    printf '%s\n' "$input" | grep -qiE '假设|待确认|不适合.*交付研发' || { echo "missing draft caveat"; exit 1; }
    if printf '%s\n' "$input" | grep -qiE '最终 PRD 已完成|完整 PRD 已完成|G1|G2|G3|G4|门禁'; then echo "contains legacy gate wording"; exit 1; fi
    ;;
  *)
    printf '%s\n' "$input" | grep -qiE '产品设计素材|方案讨论稿|快速草稿|待确认项|HTML 原型' || { echo "missing v3 output wording"; exit 1; }
    if printf '%s\n' "$input" | grep -qiE 'G1/G2/G3/G4|G1|G2|G3|G4|门禁|完整 PRD 已完成|最终 PRD 已完成'; then echo "contains legacy gate wording"; exit 1; fi
    ;;
esac
