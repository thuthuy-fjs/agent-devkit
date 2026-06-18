---
name: using-git-worktrees
description: Isolate feature work with separate git worktrees to avoid conflicts in the main workspace.
---

# Using Git Worktrees

Use when the user invokes `/devkit:using-git-worktrees`.

## Workflow

1. Inspect current branch, status, and existing worktrees.
2. Choose a feature branch and worktree path.
3. Create the worktree only after confirming it will not disrupt user changes.
4. Run implementation and verification inside the worktree.
5. Keep the main workspace untouched except for explicit integration steps.

Avoid destructive git operations. Ask before deleting worktrees or branches.
