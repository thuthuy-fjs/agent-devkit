# Agent Workflow

This is the canonical workflow for agents using this devkit.

## 1. Intake

- Restate the concrete goal only when it reduces ambiguity.
- Inspect the repository before assuming architecture, framework, or conventions.
- Identify constraints: sandbox, network, test runtime, user deadlines, branch state.
- Check relevant memory:
  - `memory/PROJECT.md`
  - `memory/DECISIONS.md`
  - `memory/USER_PREFERENCES.md`
  - `memory/HANDOFF.md`

## 2. Plan

Use `planning/PLAN_TEMPLATE.md` for non-trivial tasks.

A good plan has:

- Small steps with one active step at a time.
- Verification called out explicitly.
- No speculative refactors unless required by the goal.

Skip a written plan only for simple questions, tiny edits, or direct command requests.

## 3. Skill Selection

Before implementation, check available agent skills for a relevant workflow.

Use a skill when:

- The task matches a known workflow.
- The task involves a specialized domain.
- The task has high risk or repeated operational steps.

If no skill matches, continue with repository conventions and consider adding a skill after the task if the workflow is likely to repeat. Use `skill-resources/SKILL_TEMPLATE.md` and `skill-resources/examples/` when drafting a new reusable workflow.

## 4. Implementation

- Prefer existing project patterns over new abstractions.
- Keep edits scoped to the request.
- Protect user changes in a dirty worktree.
- Add comments only where they clarify non-obvious logic.
- Do not hide failed commands or partial verification.

## 5. Verification

Use `verification/VERIFICATION_MATRIX.md` to choose checks.

Record important commands in `verification/COMMAND_LOG_TEMPLATE.md` when the task will be handed off, reviewed, or repeated.

Verification should answer:

- What changed?
- What proves it works?
- What was not verified?
- What residual risk remains?

## 6. Review

Use `review/REVIEW_CHECKLIST.md` before final handoff.

Review stance:

- Bugs first.
- Regressions second.
- Missing tests and operational risks next.
- Summaries last.

## 7. Memory Update

Update memory only for durable information:

- Architecture decisions.
- Stable user preferences.
- Known commands and environment constraints.
- Handoff context for unfinished work.

Do not store secrets, temporary logs, or one-off speculation.

## 8. Handoff

Final response should include:

- What changed.
- Files touched when useful.
- Verification run and result.
- Any blocked checks or known risk.
- Clear next step only when it is actionable.
