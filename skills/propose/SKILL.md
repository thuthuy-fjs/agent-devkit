---
name: propose
description: "Create a complete spec proposal package from a change description: proposal, design, tasks, and approval checklist."
---

# Propose

Use when the user invokes `/devkit:propose [description]`.

Input: `$ARGUMENTS` is the change description. If it is empty, ask for the change name and goal.

Apply `planning/PRD_SCOPE.md` when the description points to a PRD. Generate the proposal package for that PRD only.

## Workflow

1. Pick a stable kebab-case change name from the description.
2. Create or update `.devkit/specs/<change-name>/`.
3. Write these files in one execution:
   - `proposal.md`: problem, goals, non-goals, scope, constraints, risks.
   - `design.md`: architecture, data flow, API/UI impact, alternatives, rollout.
   - `tasks.md`: ordered implementation checklist with verification per task.
   - `checklist.md`: design approval checklist with open questions and sign-off fields.
4. Keep assumptions explicit. Mark unknowns as open questions instead of inventing facts.
5. Do not implement product code during this command.

## Output

Summarize created files, unresolved questions, and the recommended review path.
