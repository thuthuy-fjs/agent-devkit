# Skill: API Debugging

## When To Use

Use this skill for failing API endpoints, trace IDs, error logs, bad responses, or production-like incidents.

## Procedure

1. Capture endpoint, method, status code, timestamp, user/account context, and trace ID.
2. Inspect route, controller, service, validation, auth, and data access paths.
3. Reproduce locally when possible.
4. Compare expected and actual request/response contracts.
5. Identify root cause before patching.
6. Add or update focused tests for the failure path.
7. Record verification evidence.

## Verification

- Unit or integration test for the failing path.
- Local request reproduction when feasible.
- Log review confirming the original failure mode is addressed.

## Review Focus

- Error handling.
- Backward compatibility.
- Data access safety.
- Auth and tenant boundaries.
