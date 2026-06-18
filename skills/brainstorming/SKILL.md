---
name: brainstorming
description: Explore solutions without editing code, then save a design log at the end of the session.
---

# Brainstorming

Use when the user invokes `/devkit:brainstorming`.

## Rules

- Discussion only: do not edit files or run write commands unless the user explicitly asks to save the design log.
- If the discussion is based on a PRD, apply `planning/PRD_SCOPE.md` and keep the discussion scoped to the current PRD.
- Inspect code only when it helps ground the discussion.
- Surface tradeoffs, constraints, risks, and unknowns.
- Keep multiple viable options alive until the user selects one.

## Closing Log

At the end of the session, create or update `.devkit/logs/design-log.md` with:

- Date.
- Problem statement.
- Options considered.
- Decision or current leaning.
- Open questions.
- Next recommended planning step.
