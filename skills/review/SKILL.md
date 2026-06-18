---
name: review
description: Create or refresh the design approval checklist for a named spec change.
---

# Review

Use when the user invokes `/devkit:review [name]`.

Input: `$ARGUMENTS` is the change name. If empty, list likely specs under `.devkit/specs/` and ask which one to review.

Apply `planning/PRD_SCOPE.md` when the review is based on a PRD. Refresh the checklist for that PRD or named change only.

## Workflow

1. Locate `.devkit/specs/<name>/proposal.md`, `design.md`, and `tasks.md`.
2. Create or refresh `.devkit/specs/<name>/checklist.md`.
3. Include approval gates for:
   - Requirements clarity.
   - Architecture/design fit.
   - Data model and migration risk.
   - API/UI compatibility.
   - Security and privacy.
   - Test strategy and rollback.
   - Operational readiness.
4. Preserve existing human decisions and checked items when refreshing.
5. Do not implement product code during this command.

## Output

Report checklist status, blockers, and the smallest next approval action.
