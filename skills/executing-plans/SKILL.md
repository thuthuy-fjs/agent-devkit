---
name: executing-plans
description: Execute an approved plan one step at a time with a human review gate before implementation.
---

# Executing Plans

Use when the user invokes `/devkit:executing-plans`.

## Review Gate

Before implementation, confirm there is an approved plan. If approval is unclear, stop and ask for human approval.

## Workflow

1. Read the plan and identify the next incomplete step.
2. Execute one coherent step at a time.
3. Run the verification listed for that step.
4. Update the plan status with evidence.
5. Pause at major checkpoints for review before continuing.

Do not skip failed verification. Report the failure and fix or ask for direction.
