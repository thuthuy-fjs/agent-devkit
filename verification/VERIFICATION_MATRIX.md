# Verification Matrix

Choose checks based on the change type.

| Change Type | Required Verification | Optional Verification |
| --- | --- | --- |
| Docs only | Link/path check, spell/readability pass | Markdown lint |
| Script/tooling | Run script, failure-path check | Shellcheck |
| Backend logic | Unit tests, integration tests for touched path | Local API request |
| Frontend UI | Build/typecheck, browser smoke test | Screenshots, accessibility check |
| Config | Parse/load config, run affected command | Environment parity check |
| Dependency | Install/build/test affected area | Lockfile audit |
| Database | Migration apply/rollback where available | Seeded integration test |

## Evidence Standard

For each check, record:

- Command or manual action.
- Result.
- Important output.
- Reason if skipped.
