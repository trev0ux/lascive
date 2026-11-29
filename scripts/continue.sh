#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
command -v codex >/dev/null || { echo 'Install and authenticate Codex CLI first'; exit 1; }
npm run test:preflight
npm run test:e2e
for ((i=0;i<${MAX_RUNS:-6};i++)); do
  log=$(mktemp)
  if codex exec --sandbox workspace-write 'Read AGENTS.md, .agents/skills/senior-engineer/SKILL.md, docs/design/README.md and docs/BACKLOG.md. Complete one pending item using TDD and Playwright; inspect supplied screenshots for UI work and record progress. Stop if no tasks remain. Do not push or deploy.' >"$log" 2>&1; then
    cat "$log"; rm "$log"
    npm run test
    npm run typecheck
    npm run build
    npm run test:e2e
  else
    cat "$log"
    if grep -Eiq 'rate limit|usage limit|quota exceeded|too many requests' "$log"; then rm "$log"; sleep "${RETRY_SECONDS:-3600}"; else rm "$log"; exit 1; fi
  fi
done
