---
name: rust-task-starter
description: Explore an existing Rust repository against a Jira task or pasted requirement, resolve material ambiguity, compare at least three implementation approaches, and produce a KISS/YAGNI-focused atomic commit plan. Use before implementing a Rust task; do not use for implementation-only requests that already have an approved plan.
---

# Rust Task Starter

Turn a task and the current repository state into an evidence-backed implementation plan. Analyze only: do not edit the repository, change Jira, or begin implementation unless the user separately asks for that work.

## Task Input

Treat the text following `$rust-task-starter` as `TASK`. It may be a Jira issue key, Jira URL, or pasted task text.

- If `TASK` contains the requirement, use it directly.
- If it identifies a Jira issue and a connected Jira tool is available, read the issue, description, acceptance criteria, comments, linked issues, and relevant attachments without changing them.
- If the identifier cannot be resolved, ask the user to paste the task contents. Do not guess from an issue key or URL.
- Separate explicit requirements from assumptions and inferred intent.

Invocation examples:

```text
$rust-task-starter PROJ-123
$rust-task-starter https://jira.example.com/browse/PROJ-123
$rust-task-starter Add batch execution support with the following acceptance criteria: ...
```

## 1. Investigate Before Asking Questions

First build a repository-wide map, then investigate the task-relevant paths deeply. Do not ask questions that the repository, its history, or the task already answers.

Inspect, when present and relevant:

- repository instructions such as `AGENTS.md` and contribution guidance;
- workspace layout, crates, binaries, libraries, entry points, public APIs, and ownership boundaries;
- `README`, architecture notes, changelog, task-related documentation, examples, and benchmarks;
- `Cargo.toml` manifests, workspace configuration, `Cargo.lock`, `rust-toolchain.toml`, feature flags, profiles, build scripts, and minimum supported Rust version;
- formatting, Clippy, test, coverage, documentation, audit, and packaging configuration;
- source, unit and integration tests, fixtures, snapshots, schemas, CLI/API/FFI boundaries, error types, and `unsafe` blocks related to the task;
- CI workflows and the exact commands used as quality gates;
- `git status`, recent relevant history, and blame/log context when they clarify why code exists;
- task vocabulary, analogous features, reusable primitives, call sites, trait implementations, and downstream consumers.

Use `rg --files` and targeted searches to inventory the repository before reading files. Exclude generated files, build output, vendored dependencies, binaries, and secrets. Trace the current behavior end to end rather than relying only on filenames or documentation. Compare every task requirement and acceptance criterion with concrete repository evidence.

Run safe, read-only baseline checks when practical. Record existing failures separately so the plan does not attribute them to future work or promise a falsely green baseline.

Summarize the investigation compactly as:

- current architecture and relevant execution path;
- requirement-to-code/test mapping;
- reusable components and constraints;
- confirmed gaps, contradictions, and material assumptions;
- baseline quality status.

## 2. Resolve Material Ambiguity

After investigating, ask one consolidated set of focused questions only when an answer could change behavior, public API, data compatibility, architecture, acceptance criteria, safety invariants, or the commit plan. Include the repository evidence that makes each question necessary and offer a sensible default when possible.

Wait for the answers before selecting an architecture or writing the final plan. If no material questions remain, say so and continue. When answers conflict with repository evidence or the task, surface the conflict instead of silently choosing one.

## 3. Compare At Least Three Approaches

Read [Rust philosophy](references/rust-philosophy.md) before evaluating options.

Present at least three credible, task-specific approaches. Do not pad the comparison with deliberately bad straw-man designs. Include the smallest direct change and, where credible, alternatives based on composing existing primitives or introducing a narrowly scoped type, trait, or module boundary.

Compare each option on:

- fit with the task and current architecture;
- KISS and YAGNI compliance, weighted most heavily;
- idiomatic Rust and consistency with existing project conventions;
- public API clarity, ownership and borrowing, type safety, error handling, and failure behavior;
- testability, safety, and operational risk;
- performance implications supported by evidence rather than intuition;
- implementation and maintenance cost;
- conditional principles actually triggered by repository evidence.

Use a compact table or similarly scannable format. Rate principle compliance and explain each rating with repository-specific evidence. Make one definitive choice. Prefer the smallest design that fully satisfies today's acceptance criteria; do not select traits, generics, macros, backend wrappers, or extensibility merely because they might become useful.

## 4. Produce an Atomic Commit Plan

Build the chosen design from the ground up as an ordered sequence of atomic git commits. Each commit must be independently coherent, reviewable, and leave the repository compiling and passing all checks relevant at that point. Combine a behavior change with its tests so no committed step knowingly leaves the branch broken.

For every commit specify:

1. an intent-focused commit title;
2. the behavior or foundation introduced;
3. the likely files, crates, or components affected;
4. focused tests, including failure paths and acceptance criteria covered;
5. exact repository-native validation commands.

Use the repository's established commands and tooling. Each commit's validation should include the applicable build or `cargo check`, focused tests, full test suite, `cargo fmt --check`, Clippy, and configured coverage checks. Respect workspace packages, feature matrices, targets, and toolchain pinning rather than prescribing broad flags blindly. If formatting, Clippy, or coverage tooling is absent, identify that explicitly and propose the smallest setup commit only when adding the gate is within the task's agreed scope; otherwise call it out as a prerequisite decision rather than silently expanding scope.

Keep commits free of unrelated refactors and speculative infrastructure. Put shared foundations before their consumers, compatibility or migration work before dependent behavior, and integration/documentation after core behavior. Include rollback or migration detail only when the chosen design changes persisted data or a public interface. Call out any new or changed `unsafe` invariant and how its safe wrapper and tests uphold it.

End with a requirements-to-commit coverage check so every acceptance criterion maps to implementation and tests. Stop after delivering the plan unless implementation was explicitly requested.
