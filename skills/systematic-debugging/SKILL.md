---
name: systematic-debugging
description: Debug scientifically using a strict five-step method instead of guessing.
---

# Systematic Debugging

Use when the user invokes `/devkit:systematic-debugging`.

## Five Steps

1. Reproduce: capture exact command, input, environment, and observed failure.
2. Observe: collect logs, traces, errors, diffs, and relevant code paths.
3. Hypothesize: write testable hypotheses with evidence for and against.
4. Experiment: run the smallest experiment that can falsify one hypothesis.
5. Fix and verify: implement the narrow fix, prove it works, and check regressions.

Never jump from symptom to fix without at least one falsifiable experiment.
