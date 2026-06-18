---
name: deep-review-post
description: Post an existing Deep Review report to a pull request as a non-blocking comment.
---

# Deep Review Post

Use when the user invokes `/devkit:deep-review-post`.

## Workflow

1. Locate the review report, normally `.devkit/reviews/deep-review.md`.
2. Identify the PR target from `$ARGUMENTS`, branch metadata, or `gh pr status`.
3. Ask for confirmation before posting if the target is ambiguous.
4. Post as an informational comment only. Do not request changes or block merge.
5. Include a short local summary after posting.

If GitHub CLI or authentication is unavailable, provide the exact report file and posting command.
