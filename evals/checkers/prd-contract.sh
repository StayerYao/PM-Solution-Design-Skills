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
  echo "prd contract not required for negative trigger scenario"
  exit 0
fi

case "$id" in
  complex-rules|ui-interaction)
    for term in 产品设计素材 用户流程 页面与交互 HTML\ 原型 验收口径 待确认项 正常态 等待态 空态 错误态 边界态; do
      printf '%s\n' "$input" | grep -q "$term" || { echo "missing $term"; exit 1; }
    done
    printf '%s\n' "$input" | grep -qiE '状态、异常与边界|状态异常' || { echo "missing state coverage wording"; exit 1; }
    ;;
  simple-light)
    if printf '%s\n' "$input" | grep -qiE 'Mermaid|完整状态机|规则引擎'; then echo "over-modeled simple request"; exit 1; fi
    ;;
  *)
    printf '%s\n' "$input" | grep -qiE '验收口径|成功预期|做 / 不做|做/不做|待确认项' || { echo "missing contract basics"; exit 1; }
    ;;
esac
