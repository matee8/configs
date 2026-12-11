# Rust Code Philosophy

Use these principles to compare designs and construct the implementation plan. The core principles override all others; when in doubt, choose the simpler implementation needed today.

## Core Principles

### KISS

- Use the simplest design that solves the known problem, but no simpler.
- Prefer concrete types over generics and simple functions over trait hierarchies until demonstrated complexity requires otherwise.
- Avoid abstractions whose primary justification is possible future reuse.

### YAGNI

- Do not add complex generic bounds, macros, extension traits, plugin systems, or future-proofing until two concrete use cases prove the need.
- A feature or abstraction not required by the current task or immediate known next steps does not exist yet.

### Idiomatic Rust

- Follow standard-library conventions and the project's established Rust style.
- Prefer standard traits such as `From`, `Into`, `AsRef`, and iterator traits over custom equivalents.
- Use conventional `Result` handling, iterators, ownership, and borrowing patterns, and treat Clippy as a design signal rather than only a final lint gate.

## High-Value Practices

### Familiar Public APIs

- Make APIs intuitive for their target audience. When serving users familiar with NumPy or PyTorch, preserve recognizable concepts and provide ergonomic operator overloads where they make domain objects behave naturally.
- Avoid exposing implementation jargon such as "compute kernel" unless users need the concept.

### Consistent APIs

- Express similar operations similarly.
- Keep naming, argument ordering, ownership conventions, and the use of `Result` versus `Option` predictable across modules.

### Deep Modules and Separation of Concerns

- Give modules small public interfaces that hide implementation complexity.
- Give each component one clear responsibility. Expose what callers need, not how the work is performed.

### Precise Error Handling

- Use typed error enums that distinguish actionable failure modes without creating an unnecessarily deep hierarchy.
- Return `Result` for recoverable failures. Panic only for unrecoverable violations of internal invariants.

## Conditional Principles

Apply these only when repository evidence triggers them:

- **Traits and generics:** Introduce the smallest useful trait when distinct concrete types require identical behavior and simple functions would leave harmful duplication. Do not design a plugin system or complex bounds speculatively.
- **Dependency boundaries:** Wrap external types in a newtype or struct when dependency details leak into public signatures or a supported backend boundary requires stability. Direct use is acceptable until it locks or pollutes the public API.
- **DRY through abstraction:** Abstract logic after the same behavior has been copied three times. Similar-looking code with different reasons to change may remain separate.

## Testing and Safety

- Cover every piece of logic with automated tests and strive for 100% line and branch coverage. Test observable behavior, failure paths, and safety invariants rather than implementation wording.
- Design components for isolated testing. Use dependency injection through generics only when it materially improves testability without adding disproportionate complexity.
- Contain `unsafe` code in the smallest practical scope behind a safe public wrapper.
- Document each unsafe operation with a `// SAFETY:` comment that states the invariant making it sound, and test the wrapper at its boundary.

## Data-Driven Design

- Use benchmarks, coverage reports, profiles, and flamegraphs when they can answer the design question.
- Distinguish measured evidence from intuition. Do not add machinery merely to collect metrics that cannot affect the current decision.

## Performance

- Prefer zero-cost abstractions: error handling, helper traits, and wrappers should add no runtime cost in optimized builds compared with a direct implementation.
- Trust the compiler to inline simple wrappers, then measure when performance matters.
- Avoid unnecessary cloning, allocation, and repeated work. Use borrowing and lifetimes effectively, and reuse buffers or prefer stack allocation in demonstrated hot paths.
- Do not make code more complex for hypothetical performance. Profile realistic workloads before optimizing.
