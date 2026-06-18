# Agent Devkit Instructions

Use this repository as a reusable agent workflow kit.

- Start with `AGENT_WORKFLOW.md` for the canonical process.
- Use `planning/PLAN_TEMPLATE.md` for non-trivial, risky, unclear, or multi-file work.
- Apply `planning/PRD_SCOPE.md` whenever work is based on a PRD or requirements document. Commands must target the current PRD only, not every PRD in the repository.
- Check `memory/` for durable project facts, decisions, preferences, and handoff context.
- Use `verification/VERIFICATION_MATRIX.md` to choose checks.
- Use `review/REVIEW_CHECKLIST.md` before final handoff or PR review.
- Do not store secrets, credentials, raw tokens, or private keys in memory files.

When modifying this plugin, keep Codex and Claude metadata in sync:

- Codex manifest: `.codex-plugin/plugin.json`
- Codex marketplace: `.agents/plugins/marketplace.json`
- Claude manifest: `.claude-plugin/plugin.json`
- Claude marketplace: `.claude-plugin/marketplace.json`
- Shared skill: `skills/agent-devkit/SKILL.md`
- Devkit command skills: `skills/*/SKILL.md`
- PRD scope rule: `planning/PRD_SCOPE.md`
- Skill templates and examples: `skill-resources/`
