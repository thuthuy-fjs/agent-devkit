---
name: apply-sync
description: Apply checked items from sync-proposal.md to existing documentation.
---

# Apply Sync

Use when the user invokes `/devkit:apply-sync`.

## Workflow

1. Read `.devkit/docs/sync-proposal.md`.
2. Apply `planning/PRD_SCOPE.md` if the proposal is tied to a PRD.
3. Apply only checked items for the current PRD.
4. Preserve unchecked items and manual doc edits.
5. Update the proposal with applied status.
6. Run docs validation if available.

Stop if the proposal has no checked items.
