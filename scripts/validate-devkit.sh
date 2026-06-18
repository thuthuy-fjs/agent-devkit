#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

required_files=(
  "README.md"
  "AGENT_WORKFLOW.md"
  "config/devkit.yml"
  "memory/PROJECT.md"
  "memory/DECISIONS.md"
  "memory/USER_PREFERENCES.md"
  "memory/HANDOFF.md"
  "planning/PLAN_TEMPLATE.md"
  "planning/PRD_SCOPE.md"
  "planning/TASK_BRIEF_TEMPLATE.md"
  "review/REVIEW_CHECKLIST.md"
  "review/PR_TEMPLATE.md"
  "skill-resources/SKILL_TEMPLATE.md"
  "verification/VERIFICATION_MATRIX.md"
  "verification/COMMAND_LOG_TEMPLATE.md"
)

missing=0

for file in "${required_files[@]}"; do
  if [[ ! -f "$root/$file" ]]; then
    printf 'missing: %s\n' "$file" >&2
    missing=1
  fi
done

if [[ "$missing" -ne 0 ]]; then
  exit 1
fi

if find "$root/memory" -type f -print0 | xargs -0 grep -Eiq '^[[:space:]]*(api[_-]?key|secret|private[ _-]?key|password|token)[[:space:]]*[:=]'; then
  printf 'warning: memory files may contain sensitive words; review before sharing.\n' >&2
fi

printf 'agent-devkit validation passed\n'
