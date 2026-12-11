# Python Code Philosophy

Use these principles to compare designs and construct the implementation plan. The core principles outrank all others; prefer the simpler implementation needed today.

## Core Principles

### KISS

- Write the simplest code that solves the known problem.
- Avoid abstraction layers, registries, or extensibility points until two concrete use cases prove they are necessary.
- Prefer a flat module of functions to a deep class hierarchy until demonstrated complexity requires otherwise.

### YAGNI

- Do not implement pluggable backends, plugin systems, or advanced extensibility until work is actively blocked without them.
- Potential future demand is not evidence. Do not add a feature that is not needed by the current task or the next three known features.

### Pythonic First

- Prefer EAFP, context managers, generators, and standard-library idioms.
- Prefer comprehensions to mechanical loops, `pathlib` to `os.path`, and dataclasses to handwritten initialization where appropriate.
- Implement dunder methods such as `__repr__`, `__len__`, `__call__`, and `__iter__` when they make objects work naturally with standard Python behavior.

## High-Value Practices

### Familiar APIs

- Mirror NumPy/Pandas conventions such as `axis`, `dtype`, and shape semantics when appropriate.
- Keep parameter ordering consistent and capture the convention in `CONTRIBUTING.md` when that file governs the project.

### Explicit Behavior

- Require an explicit argument when dtype promotion, copy versus view, device movement, or similar behavior would otherwise surprise users.

### Small, Composable Primitives

- Prefer a few orthogonal functions that compose well.
- A new function should justify why existing primitives cannot express the behavior cleanly.

### Actionable Failure

- Validate user input early and provide errors that suggest the fix.
- Keep exception hierarchies minimal, such as `ValidationError` and `BackendError`, only where the domain needs them.
- Never use bare `except` or `except Exception`; catch only specific exceptions the code intends to handle.

## Conditional Principles

Apply these only when repository evidence triggers them:

- **Backend abstraction:** Extract the thinnest adapter, starting with functions, only after two working backends contain harmful duplication.
- **No leaky abstractions:** Add a stable wrapper after users import internals or implementation types leak into supported usage; do not wrap preemptively.
- **Extensibility:** Add the smallest hook only when a rejected core feature blocks real work or a paying user is blocked.
- **Unsafe code:** Isolate C extensions, `ctypes`, or cffi in one module and wrap them with Pythonic errors. Ignore this for pure Python.

## Testing, Documentation, and Automation

- Optimize for fast, readable regression tests rather than coverage theater. Aim for high coverage, use pytest fixtures, and keep each test focused on one assertion or behavior.
- Do not add comments. Refactor logic that needs explanation into well-named units.
- Give every module, class, function, and private callable a comprehensive Google-style docstring.
- Enforce Ruff linting/formatting and mypy in CI; fail on regressions.

## Type Safety and Validation

- Add type hints to every function, method, and class variable, including private internals.
- Use `typing_extensions` when helpful and avoid `Any` unless no precise type is practical.
- Validate user-controlled input early. Do not add defensive assertions for conditions fully controlled by the implementation.

## Imports and Syntax

- Import modules or classes, never functions directly. For example, prefer `import numpy as np` and `np.sqrt()` over `from numpy import sqrt`.
- Order import blocks as standard library, third party, then internal library.
- Within each block, place `import X` before `from Y import Z` and alphabetize each subsection.
- Use single quotes unless double quotes avoid escaping an apostrophe.
- Use parentheses, never backslashes, for line continuation.
- Start executable scripts with `#!/usr/bin/env python3`.
- Place public methods before private methods in class definitions.
- Use lazy logging arguments, such as `logger.info('Processing %s', data)`, never f-strings in logging calls.

## Performance

- Delegate array-heavy work to NumPy or SciPy rather than looping in Python.
- Profile realistic workflows before optimizing, and require a benchmark to justify micro-optimization.
- Add a low-level escape hatch only after evidence shows the ergonomic API is materially slower than direct primitives.

## Packaging and Releases

- Follow semantic versioning and document breaking changes with migration examples.
- Do not ship APIs already intended for removal. If an unavoidable mistake requires deprecation, retain it for two minor releases with clear warnings.

## ML-Specific Guidance

- Choose batch-first or sequence-first once and document it.
- Make randomness explicit with seed arguments and document known nondeterminism.
- Fail fast on device mismatches and state dtype/device behavior clearly.
- Add helpers only for demonstrated common cases.
