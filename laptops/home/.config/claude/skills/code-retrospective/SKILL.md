---
name: code-retrospective
description: Review existing code or finished work against the coding principles and report what to simplify, make more idiomatic, or remove, without editing anything. Use at a stopping point, before submitting work, or when asked to look back on the work, review a file or the whole codebase, or judge whether code is too complex, idiomatic, or consistent with KISS and YAGNI. For a review that only hunts for bugs, use a dedicated code review instead.
---

# Code Retrospective

Judge whether the code is as simple as its job allows. The result is a report: do not edit files, even for obvious fixes, so the findings can be weighed first.

## 1. Set the Scope

Use the scope given. Without one, review the work of the current session or branch, and say which scope was chosen. For a whole codebase, map the modules first and review them all; name anything left out.

## 2. Load the Standards

- Read the [code philosophy](../shared/code-philosophy.md).
- Read the language's philosophy when one exists: [Python](../python-task-starter/references/python-philosophy.md) or [Rust](../rust-task-starter/references/rust-philosophy.md).
- Read the repository's instructions, and the task or plan behind the work when available. Documented project decisions outrank general taste.

## 3. Review

Read the code in full, with its callers and tests. Look for:

- **Needless complexity:** abstractions with one user, options nobody sets, layers that only forward calls, code for cases that cannot happen.
- **Unidiomatic code:** custom versions of what the language, standard library, or an existing dependency already provides.
- **Wasted work:** repeated computation, avoidable copies and allocations. Call it a performance problem only with a measurement.
- **Unclear code:** names, types, or comments that do not explain themselves to a new reader.
- **Inconsistency:** similar things done differently across the code.
- **Leftovers:** dead code, stale comments, and documentation that no longer matches.
- **Weak tests:** tests tied to implementation details, or important behavior without any.

Report bugs found along the way, listed first.

Check each finding before reporting it: search for other users, and read the history when code looks odd, since it may be deliberate. Drop findings that are only preference. Few solid findings are more useful than many weak ones.

## 4. Report

Start with a verdict in one or two sentences: how well the code follows the principles, and the change that matters most.

Then list the findings, most valuable first. Give each one:

- the location as `file:line`;
- the problem, and the principle it breaks;
- the smallest fix, with a short snippet when it is clearer than words;
- the cost or risk of the fix, if there is one.

Mention complexity that looks excessive but is justified, so it is not questioned again. If nothing is worth changing, say that; do not invent findings.

End by asking which findings to apply.
