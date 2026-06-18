---
name: doctor
description: "Check docs-hero installation health: Python, venv, dependencies, schema, and Mermaid CLI."
---

# Doctor

Use when the user invokes `/devkit:doctor`.

## Checks

1. Python executable and version.
2. Virtual environment presence and activation path.
3. Dependency installation status.
4. ProjectModel schema availability.
5. Mermaid CLI (`mmdc`) availability for diagram rendering.
6. Writable docs output directory.

Report pass/fail for each check and exact remediation steps.
