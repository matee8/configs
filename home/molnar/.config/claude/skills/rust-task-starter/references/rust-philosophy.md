# Rust Code Philosophy

Rust-specific practices on top of the [shared code philosophy](../../shared/code-philosophy.md), whose core principles outrank everything here.

## KISS and YAGNI in Rust

- Prefer concrete types over generics and simple functions over trait hierarchies.
- Do not add complex generic bounds, macros, extension traits, or plugin systems until two concrete use cases prove the need.

## Idiomatic Rust

- Prefer standard traits such as `From`, `Into`, `AsRef`, and iterator traits over custom equivalents.
- Use conventional `Result` handling, iterators, ownership, and borrowing patterns, and treat Clippy as a design signal rather than only a final lint gate.

## APIs

- When serving users familiar with NumPy or PyTorch, preserve recognizable concepts and provide ergonomic operator overloads where they make domain objects behave naturally.
- Avoid exposing implementation jargon such as "compute kernel" unless users need the concept.
- Keep ownership conventions and the use of `Result` versus `Option` predictable across modules.

## Error Handling

- Use typed error enums that distinguish actionable failure modes without creating an unnecessarily deep hierarchy.
- Return `Result` for recoverable failures. Panic only for unrecoverable violations of internal invariants.

## Conditional Principles

- **Traits and generics:** Introduce the smallest useful trait when distinct concrete types require identical behavior and simple functions would leave harmful duplication.
- **Dependency boundaries:** Wrap external types in a newtype or struct when dependency details leak into public signatures or a supported backend boundary requires stability. Direct use is acceptable until it locks or pollutes the public API.
- **DRY through abstraction:** Abstract logic after the same behavior has been copied three times.

## Testing and Safety

- Cover every piece of logic with automated tests and strive for 100% line and branch coverage, including safety invariants.
- Design components for isolated testing. Use dependency injection through generics only when it materially improves testability without adding disproportionate complexity.
- Document each unsafe operation with a `// SAFETY:` comment that states the invariant making it sound.

## Data-Driven Design

- Use benchmarks, coverage reports, profiles, and flamegraphs when they can answer the design question.
- Do not add machinery merely to collect metrics that cannot affect the current decision.

## Performance

- Prefer zero-cost abstractions: error handling, helper traits, and wrappers should add no runtime cost in optimized builds compared with a direct implementation.
- Trust the compiler to inline simple wrappers, then measure when performance matters.
- Avoid unnecessary cloning, allocation, and repeated work. Use borrowing and lifetimes effectively, and reuse buffers or prefer stack allocation in demonstrated hot paths.
