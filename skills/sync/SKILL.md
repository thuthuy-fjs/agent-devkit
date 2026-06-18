---
name: sync
description: Scan ORM models and REST routes, then propose documentation updates without writing docs.
---

# Sync

Use when the user invokes `/devkit:sync`.

## Workflow

1. Scan source code for ORM models, schema definitions, and REST routes.
2. Compare discovered facts with current docs.
3. Write `.devkit/docs/sync-proposal.md` with proposed updates and checkboxes.
4. Do not modify canonical docs.

The output must be reviewable by a human before `/devkit:apply-sync`.
