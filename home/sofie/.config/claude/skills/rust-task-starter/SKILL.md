---
name: rust-task-starter
description: Explore an existing Rust repository against a Jira task or pasted requirement, resolve material ambiguity, compare at least three implementation approaches, and produce a KISS/YAGNI-focused atomic commit plan. Use before implementing a Rust task; do not use for implementation-only requests that already have an approved plan.
---

# Rust Task Starter

Follow the [task workflow](../shared/task-workflow.md), with `TASK` being the text after `/rust-task-starter`. This file adds the Rust-specific items for each step.

```text
/rust-task-starter PROJ-123
/rust-task-starter https://jira.example.com/browse/PROJ-123
/rust-task-starter Add batch execution support with the following acceptance criteria: ...
```

## 1. Investigate

Also inspect, when present and relevant:

- workspace layout, crates, binaries, and libraries;
- benchmarks;
- `Cargo.toml` manifests, workspace configuration, `Cargo.lock`, `rust-toolchain.toml`, feature flags, profiles, build scripts, and the minimum supported Rust version;
- Clippy, coverage, documentation, and audit configuration;
- unit and integration tests, snapshots, FFI boundaries, error types, and `unsafe` blocks related to the task;
- trait implementations among the reusable primitives and call sites.

## 2. Resolve Ambiguity

Safety invariants also count as material: ask when an answer could change one.

## 3. Compare Approaches

Read [Rust philosophy](references/rust-philosophy.md) together with the shared code philosophy. Narrowly scoped boundaries may be a type, trait, or module. Also compare each option on:

- ownership and borrowing in the public API;
- safety risk;
- performance implications supported by evidence rather than intuition.

Do not select traits, generics, macros, or backend wrappers merely because they might become useful.

## 4. Commit Plan

Name the affected crates along with files and components. Each commit's validation includes `cargo check` or the applicable build, focused tests, the full test suite, `cargo fmt --check`, Clippy, and configured coverage checks. Respect workspace packages, feature matrices, targets, and toolchain pinning rather than prescribing broad flags blindly. If formatting, Clippy, or coverage tooling is absent, treat it as a missing gate as the workflow describes.

Call out any new or changed `unsafe` invariant, and how its safe wrapper and tests uphold it.
