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
  echo "technical boundary not required for negative trigger scenario"
  exit 0
fi

if printf '%s\n' "$input" | grep -qiE '(GET|POST|PUT|DELETE|PATCH)[[:space:]]+/api/|请求体|响应体|字段类型|表结构|主键|外键|索引|伪代码|[0-9]+[[:space:]]*人天'; then
  echo "technical or estimate boundary violation"
  exit 1
fi
