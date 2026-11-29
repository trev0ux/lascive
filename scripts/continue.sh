#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
command -v codex >/dev/null || { echo 'Install and authenticate Codex CLI first'; exit 1; }
for ((i=0;i<${MAX_RUNS:-6};i++)); do
  log=$(mktemp)
  if codex exec --sandbox workspace-write 'Read AGENTS.md and docs/BACKLOG.md. Complete one pending item, run relevant tests and record progress. Stop if no tasks remain. Do not push or deploy.' >"$log" 2>&1; then
    cat "$log"; rm "$log"
  else
    cat "$log"
    if grep -Eiq 'rate limit|usage limit|quota exceeded|too many requests' "$log"; then rm "$log"; sleep "${RETRY_SECONDS:-3600}"; else rm "$log"; exit 1; fi
  fi
done
