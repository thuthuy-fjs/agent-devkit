---
name: agent-devkit
description: Use this workflow kit for non-trivial coding-agent tasks that need planning, durable context, verification evidence, reusable skills, review discipline, or handoff notes.
---

# Agent Devkit

Use `${CLAUDE_SKILL_DIR}` when running under Claude Code to locate this skill directory. Otherwise, locate the plugin root by finding this `SKILL.md` under `skills/agent-devkit/` and walking two directories up.

## Workflow

1. Read `AGENT_WORKFLOW.md` from the plugin root.
2. If the task is based on a PRD or requirements document, read `planning/PRD_SCOPE.md` and apply it before planning or editing.
3. Check relevant files under `memory/` before making assumptions.
4. Use `planning/PLAN_TEMPLATE.md` for non-trivial, risky, unclear, or multi-file work.
5. Check `skill-resources/examples/` and `skill-resources/SKILL_TEMPLATE.md` before creating a repeated workflow.
6. Use `verification/VERIFICATION_MATRIX.md` to choose checks and `verification/COMMAND_LOG_TEMPLATE.md` when evidence should be preserved.
7. Use `review/REVIEW_CHECKLIST.md` before handoff.
8. Update `memory/` only for durable project facts, decisions, preferences, or unfinished handoff context. Do not store secrets.

## References

- `AGENT_WORKFLOW.md`: canonical process.
- `config/devkit.yml`: devkit configuration and required files.
- `memory/`: durable project facts, decisions, preferences, and handoff.
- `planning/`: plan and task brief templates.
- `planning/PRD_SCOPE.md`: current-PRD scoping rule.
- `review/`: review checklist and PR template.
- `verification/`: verification matrix and command log template.
- `skill-resources/`: skill template and example workflows.
- `scripts/validate-devkit.sh`: structure and sensitive-word validation.
