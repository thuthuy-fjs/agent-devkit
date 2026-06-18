---
name: deep-review
description: Perform a multi-perspective deep code review on a PR, branch, commit range, or git diff.
---

# Deep Review

Use when the user invokes `/devkit:deep-review [target]`.

Input: `$ARGUMENTS` is the review target. It may be a PR number, branch, commit range, or empty for the working tree diff.

## Workflow

1. Resolve the target and collect the diff.
2. Review from five perspectives:
   - Correctness and regressions.
   - Security and privacy.
   - Tests and verification.
   - Architecture and maintainability.
   - Operations and rollout risk.
3. Use parallel subagents where available; otherwise perform the perspectives sequentially.
4. Deduplicate findings and rank by severity.
5. Write `.devkit/reviews/deep-review.md`.

## Output

Lead with findings, each with file/line references when available. Do not request changes automatically.
