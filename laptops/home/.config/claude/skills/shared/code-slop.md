# Code Slop

Junk that coding agents often leave behind: code that looks careful or complete but does nothing useful. An entry is a reason to look closer, not a verdict. The project's own rules outrank this list; required docstrings, for example, are not slop.

## Code

| Kind | Looks like | Legitimate when |
|---|---|---|
| Guard that cannot trigger | `try` around code that cannot raise; `getattr` or a null check on a field that always exists | Someone can name how it fails, or the data comes from outside |
| Hidden failure | returning `None`, `0`, or an empty list on error; logging and carrying on; `.get(key, default)` for a required key | The caller can tell it from a real result, and wants it |
| Restating comment | `# increment the counter`; notes about the edit, such as "now uses the new parser" | It explains why, not what |
| Empty wrapper | a function or class that only forwards to another | It is a boundary that is public or really varies |
| Overbuilt structure | an interface with one implementation, a class for one call, a factory for one type | A second real use exists today |
| Unused flexibility | parameters, flags, and settings that every caller leaves at one value | It is documented for outside users |
| Unwanted compatibility | aliases, old formats, and "legacy" paths in code that nobody depends on | A released version or stored data needs it |
| Unneeded fallback | an optional import of a required dependency; a second method in case the first fails | Both paths are supported and tested |
| Reinvented helper | a second retry, parser, or path function beside the existing one | They change for different reasons |
| Copied logic | the same rule, regex, or constant in several places | As above |
| Symptom patch | cleaning up a value in each caller instead of where it goes wrong | The source is outside the project |
| Repeated validation | checking again what a type or an earlier step guarantees | It crosses a trust boundary |
| Silenced checker | `# type: ignore`, `Any`, `#[allow]`, or casts that hide a real mismatch | The tool is wrong, and a note says why |
| Compiler appeasement (Rust) | `clone()` or `Arc<Mutex<T>>` added only to satisfy the borrow checker | Ownership is really shared |
| Leftovers | unused code, debug output, stale plans, one-off scripts, unused dependencies | Something loads it indirectly |

## Tests

| Kind | Looks like | Legitimate when |
|---|---|---|
| Cannot fail | no assertion; asserting a constant; `>= 0` on a length; an expected value computed by the code under test | Not crashing is the behavior being tested |
| Tests the mock | asserting what the mock was told to return; everything but the call is mocked | The interaction itself is the contract |
| Tests the framework or types | checking that a dataclass stores its fields | The project customizes that behavior |
| Mirrors the code | breaks on every refactor, but not on a bug | Rarely |
| Repeats another test | the same path with different values that change nothing | The values are real edge cases |
| Checks for something removed | asserting that an old function is gone | Its return would be harmful |
| Adjusted to pass | an expected value changed to match wrong output; a loosened tolerance; a skip | The requirement changed |
