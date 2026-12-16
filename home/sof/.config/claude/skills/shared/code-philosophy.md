# Code Philosophy

Use these principles to compare designs and construct the implementation plan. The core principles outrank all others; when in doubt, choose the simpler implementation needed today. The language philosophy adds language-specific practices on top of these.

## Core Principles

### KISS

- Write the simplest code that solves the known problem, but no simpler.
- Prefer concrete types and plain functions to class or trait hierarchies, generics, and registries until demonstrated complexity requires otherwise.
- Avoid abstractions whose primary justification is possible future reuse.

### YAGNI

- Do not implement pluggable backends, plugin systems, extension points, or future-proofing until work is actively blocked without them.
- Potential future demand is not evidence. A feature or abstraction not required by the current task or the immediate known next steps does not exist yet.

### Idiomatic Code

- Follow the language's standard-library conventions and the project's established style.
- Prefer standard protocols, traits, and idioms to custom equivalents.

## High-Value Practices

### Familiar, Consistent APIs

- Make APIs intuitive for their target audience and mirror conventions those users already know.
- Express similar operations similarly: keep naming, argument ordering, and return and error conventions predictable across modules.

### Small, Composable Units

- Prefer a few orthogonal functions that compose well. A new function should justify why existing primitives cannot express the behavior cleanly.
- Give modules small public interfaces that hide implementation complexity, and give each component one clear responsibility. Expose what callers need, not how the work is performed.

### Actionable Failure

- Validate user-controlled input early and provide errors that state the problem and suggest the fix.
- Keep error hierarchies minimal: distinguish actionable failure modes only where the domain needs them.
- Handle only the failures the code intends to handle; never catch everything.

## Conditional Principles

Apply these only when repository evidence triggers them:

- **Abstraction:** Extract the thinnest shared interface or adapter only after concrete duplicated cases cause real harm. Similar-looking code with different reasons to change may remain separate.
- **Dependency boundaries:** Wrap an external type only when it leaks into public signatures or a supported boundary requires stability. Do not wrap preemptively.
- **Unsafe or foreign code:** Contain it in the smallest practical scope behind a safe, idiomatic wrapper, and test the wrapper at its boundary.

## Testing

- Test observable behavior and failure paths rather than implementation details.
- Aim for high coverage without coverage theater, and keep tests fast, focused, and readable.

## Performance

- Profile realistic workloads before optimizing, and distinguish measured evidence from intuition.
- Do not make code more complex for hypothetical performance.
