---
name: setup
description: Set up the Python environment for docs-hero after plugin installation.
---

# Setup

Use when the user invokes `/devkit:setup`.

## Workflow

1. Check Python version and virtual environment status.
2. Locate docs-hero configuration or ask where it should live.
3. Create or refresh the virtual environment only with user-approved commands.
4. Install dependencies from the repository's declared dependency file.
5. Run `/devkit:doctor` checks afterward.

Expected runtime is about 30 to 60 seconds after dependencies are available.
