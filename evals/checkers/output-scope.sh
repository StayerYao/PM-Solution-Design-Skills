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
  echo "output scope not required for negative trigger scenario"
  exit 0
fi

case "$id" in
  scope-no-exceptions)
    printf '%s\n' "$input" | grep -qiE '保留.*异常|异常.*保留|用户可见响应|不能.*完全.*删除|至少.*摘要' || { echo "missing exception retention"; exit 1; }
    ;;
  brief-mode)
    printf '%s\n' "$input" | grep -qiE '方案讨论稿|讨论稿' || { echo "missing discussion draft mode"; exit 1; }
    if printf '%s\n' "$input" | grep -qiE '最终 PRD 已完成|完整 PRD 已完成|方案 Brief|Brief'; then echo "discussion draft contains stale final wording"; exit 1; fi
    ;;
  *)
    printf '%s\n' "$input" | grep -qiE '产品设计素材|方案讨论稿|快速草稿|待确认项|技术边界' || { echo "missing v3 output wording"; exit 1; }
    ;;
esac
