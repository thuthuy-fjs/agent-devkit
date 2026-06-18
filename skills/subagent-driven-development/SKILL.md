---
name: subagent-driven-development
description: Decompose an approved plan into independent workstreams and execute them with subagents where available.
---

# Subagent Driven Development

Use when the user invokes `/devkit:subagent-driven-development`.

## Workflow

1. Read the approved plan.
2. Split work into independent units with clear inputs and outputs.
3. Use subagents only for units that can run without conflicting file edits.
4. Assign each subagent a narrow task, expected deliverable, and verification command.
5. Merge results manually, resolving conflicts in the main thread.
6. Run final integrated verification.

If subagent tools are unavailable, fall back to sequential execution and say so.
