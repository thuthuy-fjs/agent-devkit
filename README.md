# Agent Devkit

A lightweight workflow kit for agents that need to plan, remember context, verify work, use skills consistently, and review changes before handoff.

## What This Provides

- Planning: a repeatable plan format with status tracking.
- Memory: durable project facts, decisions, user preferences, and handoff notes.
- Verification: command-based and manual checks with evidence.
- Skills: reusable task-specific procedures.
- Review: a review-first checklist for bugs, regressions, risks, and missing tests.

## Directory Layout

```text
agent-devkit/
  README.md
  AGENT_WORKFLOW.md
  config/
    devkit.yml
  memory/
    PROJECT.md
    DECISIONS.md
    USER_PREFERENCES.md
    HANDOFF.md
  planning/
    PLAN_TEMPLATE.md
    TASK_BRIEF_TEMPLATE.md
  review/
    REVIEW_CHECKLIST.md
    PR_TEMPLATE.md
  skills/
    SKILL_TEMPLATE.md
    examples/
      api-debugging.md
      frontend-implementation.md
  verification/
    VERIFICATION_MATRIX.md
    COMMAND_LOG_TEMPLATE.md
  scripts/
    validate-devkit.sh
```

## Agent Workflow

Use [AGENT_WORKFLOW.md](./AGENT_WORKFLOW.md) as the canonical process. Agents should:

1. Read memory files relevant to the task.
2. Create or update a plan for non-trivial work.
3. Use a matching skill when one exists.
4. Implement the smallest coherent change.
5. Run verification and record evidence.
6. Review before final response or PR.
7. Update memory when the task changes durable project knowledge.

## Quick Start

```bash
cd agent-devkit
./scripts/validate-devkit.sh
```

Copy or adapt this directory into any repository where multiple agents need to follow the same delivery workflow.
