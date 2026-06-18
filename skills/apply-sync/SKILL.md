---
name: apply-sync
description: Apply checked items from sync-proposal.md to existing documentation.
---

# Apply Sync

Use when the user invokes `/devkit:apply-sync`.

## Workflow

1. Read `.devkit/docs/sync-proposal.md`.
2. Apply only checked items.
3. Preserve unchecked items and manual doc edits.
4. Update the proposal with applied status.
5. Run docs validation if available.

Stop if the proposal has no checked items.
