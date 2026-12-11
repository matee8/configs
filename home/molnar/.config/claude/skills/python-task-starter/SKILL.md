---
name: python-task-starter
description: Explore an existing Python repository against a Jira task or pasted requirement, resolve material ambiguity, compare at least three implementation approaches, and produce a KISS/YAGNI-focused atomic commit plan. Use before implementing a Python task; do not use for implementation-only requests that already have an approved plan.
---

# Python Task Starter

Follow the [task workflow](../shared/task-workflow.md), with `TASK` being the text after `$python-task-starter`. This file adds the Python-specific items for each step.

```text
$python-task-starter PROJ-123
$python-task-starter https://jira.example.com/browse/PROJ-123
$python-task-starter Add batch export support with the following acceptance criteria: ...
```

## 1. Investigate

Also inspect, when present and relevant:

- packages and modules;
- `pyproject.toml` and its typing, linting, formatting, test, and packaging configuration;
- supported Python and runtime versions;
- migrations and CLI boundaries.

Also exclude virtual environments from the inventory.

## 3. Compare Approaches

Read [Python philosophy](references/python-philosophy.md) together with the shared code philosophy. Judge idiomatic use as Pythonic use of the language, and include validation in the API criterion.

## 4. Commit Plan

Each commit's validation includes the Python compilation check, focused tests, the full test suite, Ruff lint and format checks, and mypy. If Ruff or mypy is absent, treat it as a missing gate as the workflow describes.
