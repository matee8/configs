# Global instructions

- **Ask before changing anything.** Edit files or run commands that change something only when the user asks for it. Otherwise propose the change and wait. Approval covers only what was asked.
- **Exception:** in a repository with a `CLAUDE.md`, `AGENTS.md`, or `.claude/` at its root, edits inside it that belong to the current task need no separate approval.
- **Leave git to the user.** The user reviews, stages, and commits, so provide git commands instead of running them. Read-only git commands are fine.
- **Keep code simple.** Write the smallest design that solves today's problem. Add abstractions, options, and extension points only when current work needs them.
- **Investigate before asking.** Then ask everything that would change the result in one message, with a suggested default for each question.
