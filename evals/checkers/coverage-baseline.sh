#!/usr/bin/env bash
set -euo pipefail
id=${1:?id}
input=$(cat)

require_terms() {
  for term in "$@"; do
    printf '%s\n' "$input" | grep -qiE "$term" || { echo "missing $term"; exit 1; }
  done
}

scenario_file="evals/scenarios/${id}.json"
coverage_required="false"
if [ -f "$scenario_file" ]; then
  coverage_required=$(python3 -c "import json; print(str(json.load(open('$scenario_file')).get('coverageBaseline', False)).lower())")
fi

if [ "$coverage_required" != "true" ]; then
  echo "coverage baseline not required for this scenario"
  exit 0
fi

case "$id" in
  coverage-baseline|complex-rules|ui-interaction)
    require_terms '状态、异常与边界|状态异常' 正常态 等待态 空态 错误态 边界态
    ;;
  *)
    require_terms '状态、异常与边界|状态异常' 正常态 等待态 空态 错误态 边界态
    ;;
esac
