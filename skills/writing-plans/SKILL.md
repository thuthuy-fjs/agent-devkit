---
name: writing-plans
description: Draft a detailed multi-step implementation plan from an agreed idea or design.
---

# Writing Plans

Use when the user invokes `/devkit:writing-plans`.

## Workflow

1. Read the agreed proposal/design or ask for the source idea.
2. Apply `planning/PRD_SCOPE.md` when the source idea comes from a PRD.
3. Write a plan with small ordered steps, dependencies, expected files, and verification.
4. Include risk controls and rollback notes for risky changes.
5. Store the plan in `.devkit/plans/<plan-name>.md` unless the user wants it inline only.
6. Do not implement code while writing the plan.

## Plan Format

- Goal.
- Context and constraints.
- Step-by-step tasks.
- Verification matrix.
- Review gates.
- Open questions.
