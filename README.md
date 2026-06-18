# Agent Devkit

A lightweight workflow kit for agents that need to plan, remember context, verify work, use skills consistently, and review changes before handoff.

This repository can be used directly as a Codex plugin marketplace and a Claude Code plugin marketplace.

## What This Provides

- Planning: a repeatable plan format with status tracking.
- PRD scoping: commands target the current PRD only instead of every PRD in the repository.
- Memory: durable project facts, decisions, user preferences, and handoff notes.
- Verification: command-based and manual checks with evidence.
- Skills: reusable task-specific procedures.
- Review: a review-first checklist for bugs, regressions, risks, and missing tests.

## Directory Layout

```text
agent-devkit/
  AGENTS.md
  CLAUDE.md
  README.md
  AGENT_WORKFLOW.md
  .agents/
    plugins/
      marketplace.json
  .codex-plugin/
    plugin.json
  .claude-plugin/
    marketplace.json
    plugin.json
  config/
    devkit.yml
  memory/
    PROJECT.md
    DECISIONS.md
    USER_PREFERENCES.md
    HANDOFF.md
  planning/
    PRD_SCOPE.md
    PLAN_TEMPLATE.md
    TASK_BRIEF_TEMPLATE.md
  review/
    REVIEW_CHECKLIST.md
    PR_TEMPLATE.md
  skills/
    agent-devkit/
      SKILL.md
  skill-resources/
    SKILL_TEMPLATE.md
    examples/
      api-debugging.md
      frontend-implementation.md
  verification/
    VERIFICATION_MATRIX.md
    COMMAND_LOG_TEMPLATE.md
  scripts/
    validate-devkit.sh
```

## Agent Workflow

Use [AGENT_WORKFLOW.md](./AGENT_WORKFLOW.md) as the canonical process. Agents should:

1. Read memory files relevant to the task.
2. Apply [PRD_SCOPE.md](./planning/PRD_SCOPE.md) when the task is based on a PRD or requirements document.
3. Create or update a plan for non-trivial work.
4. Use a matching skill when one exists.
5. Implement the smallest coherent change.
6. Run verification and record evidence.
7. Review before final response or PR.
8. Update memory when the task changes durable project knowledge.

## PRD Scope

Devkit commands apply to the current PRD only. The current PRD is resolved from command arguments first, then the PRD mentioned or attached in the active Codex or Claude thread, then `.devkit/current-prd`.

Example pointer file:

```text
docs/prd/payment-refund.md
```

If multiple PRDs match, the agent must ask which PRD to use instead of updating every PRD.

## Quick Start

```bash
cd agent-devkit
./scripts/validate-devkit.sh
```

Copy or adapt this directory into any repository where multiple agents need to follow the same delivery workflow.

## Install As A Plugin

Replace `owner/repo` with the GitHub repository where this project is published.

### Codex

Add the repository as a marketplace:

```bash
codex plugin marketplace add owner/repo
```

Then open Codex, run `/plugins`, select the `Agent Devkit` marketplace, and install `devkit`.

For local testing before publishing:

```bash
codex plugin marketplace add ./agent-devkit
```

### Claude Code

Add the repository as a marketplace from Claude Code:

```text
/plugin marketplace add owner/repo
/plugin install devkit@agent-devkit
```

For local testing before publishing:

```bash
cd agent-devkit
claude --plugin-dir .
```

Then invoke the shared skill:

```text
/devkit:agent-devkit
```

## Commands

After installing the plugin, Claude Code exposes these namespaced skills as slash commands. Codex exposes the same entries as plugin skills.

### Spec Workflow

- `/devkit:propose [description]`: create a full proposal, design, tasks, and checklist package.
- `/devkit:review [name]`: create or refresh a design approval checklist for a change.

### Plan And Build

- `/devkit:brainstorming`: explore solutions without code edits and save a design log at session end.
- `/devkit:writing-plans`: draft a detailed multi-step implementation plan.
- `/devkit:executing-plans`: execute an approved plan one step at a time behind a review gate.
- `/devkit:subagent-driven-development`: split an approved plan into parallel subagent workstreams.
- `/devkit:test-driven-development`: use strict red-green-refactor TDD.
- `/devkit:systematic-debugging`: debug through reproduce, observe, hypothesize, experiment, fix.
- `/devkit:dispatching-parallel-agents`: dispatch two or more independent tasks to subagents.
- `/devkit:using-git-worktrees`: isolate feature work with git worktrees.

### Code Review

- `/devkit:deep-review [target]`: run a multi-perspective deep review on a PR, branch, range, or diff.
- `/devkit:deep-review-doctor`: check whether Deep Review prerequisites are ready.
- `/devkit:deep-review-post`: post an existing Deep Review report to a PR as a non-blocking comment.

### Doc Generation

- `/devkit:setup`: set up the Python environment for docs-hero.
- `/devkit:init`: generate first-run docs from a ProjectModel JSON in `JP`, `EN`, or `VN`.
- `/devkit:update-doc`: apply an approved change or plan to existing docs while preserving manual edits.
- `/devkit:sync`: scan ORM models and REST routes and propose doc updates without writing docs.
- `/devkit:apply-sync`: apply checked items from `sync-proposal.md` to docs.
- `/devkit:doctor`: check docs-hero installation health.

## Repository Instructions

- `AGENTS.md` lets Codex and other agents pick up the repository workflow directly.
- `CLAUDE.md` imports `AGENTS.md` so Claude Code uses the same instructions.
- `skills/agent-devkit/SKILL.md` is the shared plugin skill entrypoint.
- `skill-resources/` contains reusable skill templates and examples that are not loaded as plugin skills.
