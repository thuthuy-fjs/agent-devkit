# Review Checklist

Use this before final handoff or PR creation.

## Correctness

- Does the change satisfy the actual user request?
- Are edge cases handled?
- Are errors surfaced clearly?
- Are assumptions documented?

## Regression Risk

- Could existing workflows break?
- Did public APIs, schemas, routes, config, or commands change?
- Are migrations, compatibility, or rollout steps needed?

## Tests

- Were relevant automated tests run?
- Were tests added or updated for changed behavior?
- If tests were not run, is the reason stated?

## Security And Privacy

- No secrets, tokens, private keys, or credentials added.
- No sensitive data written to memory files.
- Inputs are validated where needed.

## Maintainability

- Follows existing project patterns.
- No unrelated refactors.
- Names are clear.
- Comments explain only non-obvious logic.

## Handoff

- Final response includes changed files, verification, and residual risk.
- Memory updated only for durable facts.
