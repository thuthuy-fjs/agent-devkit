---
name: update-doc
description: Apply an approved change or plan to existing documentation while preserving manual edits.
---

# Update Doc

Use when the user invokes `/devkit:update-doc`.

## Workflow

1. Identify the approved change, proposal, or plan from `$ARGUMENTS`.
2. Apply `planning/PRD_SCOPE.md` if the change, proposal, or plan is tied to a PRD.
3. Read existing docs and detect manual edits.
4. Apply the minimal documentation update for the current PRD only.
5. Preserve hand-written sections unless the approved change explicitly replaces them.
6. Run available docs validation.

Report changed docs and any unresolved conflicts.
