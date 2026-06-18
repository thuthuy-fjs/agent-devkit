# PRD Scope Rule

Use this rule whenever a Devkit command or skill works from a PRD, requirements document, proposal, design, plan, or docs change.

## Current PRD

Resolve the current PRD in this order:

1. A PRD path, name, or document explicitly passed in the command arguments.
2. A PRD file mentioned, attached, or selected in the current Codex or Claude thread.
3. The path stored in `.devkit/current-prd`, if that file exists.

If none of these identify exactly one PRD, ask the user to choose one. Do not infer by scanning every PRD and applying the command globally.

## Scope Boundary

When a current PRD is resolved:

- Read that PRD and directly linked files only.
- Write outputs under a PRD-specific location such as `.devkit/specs/<prd-name>/`, `.devkit/plans/<prd-name>.md`, or docs sections explicitly mapped to that PRD.
- Preserve unrelated PRDs, specs, plans, checklists, and docs.
- Do not bulk-refresh all proposals, all plans, all checklists, or all generated docs unless the user explicitly asks for a global operation.

## Ambiguity

Stop and ask for clarification when:

- More than one PRD matches the input.
- The current thread mentions multiple PRDs without selecting one.
- `.devkit/current-prd` points to a missing file.
- The requested output would affect documents outside the current PRD scope.
