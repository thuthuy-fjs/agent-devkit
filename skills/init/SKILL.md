---
name: init
description: Generate first-run project documentation from a ProjectModel JSON in JP, EN, or VN.
---

# Init Docs

Use when the user invokes `/devkit:init`.

Input should include a ProjectModel JSON path and one language: `JP`, `EN`, or `VN`.

Apply `planning/PRD_SCOPE.md` if the ProjectModel or input is tied to a PRD. Generate docs for that PRD only unless the user explicitly asks for a global documentation set.

## Workflow

1. Validate the input file exists and is valid JSON.
2. Validate the requested language.
3. Generate initial documentation such as SRS, API, DB, and architecture docs.
4. Preserve generated outputs under the configured docs directory.
5. Run schema and link checks if available.

If docs-hero is not set up, run `/devkit:doctor` and recommend `/devkit:setup`.
