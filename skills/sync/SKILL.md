---
name: sync
description: Scan ORM models and REST routes, then propose documentation updates without writing docs.
---

# Sync

Use when the user invokes `/devkit:sync`.

## Workflow

1. Apply `planning/PRD_SCOPE.md` when a current PRD is selected.
2. Scan only source areas relevant to the current PRD unless the user explicitly asks for a global sync.
3. Compare discovered facts with current docs.
4. Write `.devkit/docs/sync-proposal.md` with proposed updates and checkboxes.
5. Do not modify canonical docs.

The output must be reviewable by a human before `/devkit:apply-sync`.
