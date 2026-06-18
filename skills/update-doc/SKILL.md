---
name: update-doc
description: Apply an approved change or plan to existing documentation while preserving manual edits.
---

# Update Doc

Use when the user invokes `/devkit:update-doc`.

## Workflow

1. Identify the approved change, proposal, or plan from `$ARGUMENTS`.
2. Read existing docs and detect manual edits.
3. Apply the minimal documentation update.
4. Preserve hand-written sections unless the approved change explicitly replaces them.
5. Run available docs validation.

Report changed docs and any unresolved conflicts.
