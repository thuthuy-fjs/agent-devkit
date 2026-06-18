---
name: dispatching-parallel-agents
description: Split two or more independent tasks across subagents for parallel execution.
---

# Dispatching Parallel Agents

Use when the user invokes `/devkit:dispatching-parallel-agents`.

## Workflow

1. Identify independent tasks with non-overlapping write sets.
2. Define a deliverable, context package, and verification for each task.
3. Dispatch subagents where tool support exists.
4. Keep shared decisions in the main thread.
5. Integrate outputs, inspect conflicts, and run final verification.

If fewer than two independent tasks exist, do not dispatch. Explain the sequential path.
