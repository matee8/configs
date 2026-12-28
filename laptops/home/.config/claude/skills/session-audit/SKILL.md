---
name: session-audit
description: Audit past agent sessions in the current project for time lost to slow tool calls, waiting, or limited CPU, RAM, or GPU, and report ranked ways to save time and compute, without editing anything. Use when agents feel slow, when parallel agents slow each other down, when builds, tests, or checks take too long or run out of memory, or when asked for tool call wins or compute wins. To benchmark or speed up one specific program, use optimize instead.
---

# Session Audit

Find where past sessions spent their time, why, and how the codebase and the workflow could need less of it. The result is a report: do not edit files, and leave git to the user.

## 1. Collect the Evidence

Transcripts are in `${CLAUDE_CONFIG_DIR:-~/.claude}/projects/<project path>/`, with every character of the path that is not a letter or digit replaced by `-`, as `*.jsonl` files. Include subagent transcripts in the subfolders and the project's worktrees. State the period covered.

Parse them with a script in the scratch directory; do not read them whole. Collect:

- **Time per tool:** the time from each call to its result, as count, total, median, and longest. Split shell commands by kind; for compound commands, find the part that was slow.
- **Repeated work:** the same build, test run, or install repeated with no relevant change in between.
- **Avoidable waiting:** fixed `sleep`s, polling, slow hooks, approval prompts, network calls, and independent calls made one by one.
- **Contention:** heavy commands that overlapped, across all projects, since they share one machine. Compare the same command alone and overlapped.
- **Failures:** out-of-memory errors and kills, on the CPU or GPU, exit code 137, timeouts, waits for locks, full disks.
- **Workarounds:** `nice`, `taskset`, thread limits, or skipped tests, and what the user said about slowness.

Read around each match before counting it:

- Time to a result includes waiting for the user's approval. A trivial command that took long points to that, or to a busy machine; say when the two cannot be told apart.
- Calls that ran in parallel overlap, so their times do not add up to time waited.
- Commands sent to the background return at once, so their real duration is elsewhere.
- Error words also appear in files and pages that were only read.

Transcripts can contain secrets. Quote only the commands and errors needed.

## 2. Confirm the Cause

Sort the slow calls by cause: compute, network, locks, approval, or plain waiting. For those that look limited by compute, record the machine's cores, RAM, and GPU memory, then rerun the costliest commands that are safe to repeat, one at a time, measuring wall time, CPU time, and peak memory. Ask before anything that takes more than a few minutes.

## 3. Find the Wins

Consider, in this order:

1. **Do not run it:** duplicate or unneeded work.
2. **Run less:** only affected tests, incremental checks, a smaller default test set.
3. **Reuse results:** caches shared between sessions and worktrees.
4. **Stop waiting:** run independent calls together, wait for events instead of sleeping, allow safe commands without a prompt.
5. **Limit it:** fewer threads or workers per agent, or one heavy job at a time.
6. **Make it cheaper:** faster tools, settings, or code.

Judge a win by the total time it saves, not by its speedup alone. Mark those that could plausibly be 10x faster.

Cover both the codebase and the workflow, such as agent instructions and hooks. Never weaken what the checks catch without saying so.

## 4. Report

Start with the main bottleneck and the win that matters most. Show where the time went, per tool and kind of command. Then rank the wins by size, lowest risk first among equals:

| Win | Size | Risk | Evidence | Measured or estimated |
|---|---|---|---|---|

Size and risk are high, medium, or low. Say what each size means in time or memory saved. Below the table, give each win the smallest change that achieves it, the files affected, and how to check it worked. Keep wins independent, so each can be applied and committed alone.

List slow things that are not worth fixing in one line each. If there are no real wins, say so.

End by asking which wins to apply. Apply them one at a time, and measure each against its baseline.
