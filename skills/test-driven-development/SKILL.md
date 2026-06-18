---
name: test-driven-development
description: "Apply strict TDD discipline: write a failing test, implement the smallest code, then refactor."
---

# Test Driven Development

Use when the user invokes `/devkit:test-driven-development`.

## Red Green Refactor

1. Identify the behavior and existing test style.
2. Write or update a test that fails for the right reason.
3. Run the focused test and capture the failure.
4. Implement the smallest code change to pass.
5. Run the focused test again.
6. Refactor only after green tests.
7. Run broader verification when the blast radius warrants it.

Do not write implementation before the failing test unless the user explicitly opts out.
