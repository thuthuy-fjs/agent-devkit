---
name: deep-review-doctor
description: "Check whether the Deep Review workflow is ready: git state, target availability, subagent support, and PR tooling."
---

# Deep Review Doctor

Use when the user invokes `/devkit:deep-review-doctor`.

## Checks

1. Confirm this is a git repository.
2. Check for a clean enough working tree or identify pending local changes.
3. Verify the review target can be resolved: PR, branch, commit range, or working tree diff.
4. Check whether subagent tools are available.
5. Check whether PR posting tools are available if posting is desired.
6. Report missing prerequisites and exact remediation commands.

Do not post comments or change code during doctor checks.
