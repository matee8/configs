---
name: ci-audit
description: Audit a project's CI pipelines for wasted time, and report ranked ways to make them faster with estimated savings, without editing anything. Use when CI is slow, when asked for CI wins, or when asked to speed up, parallelize, or cache a workflow. For tests that are slow or flaky themselves, use test-audit instead.
---

# CI Audit

Find what makes CI slow, and how much each fix would save. The result is a report: do not edit workflows, start or cancel runs, or change caches, and leave git to the user.

Suggest only changes that work on the free runners the project already uses. Do not consider paid runners or services.

## 1. Measure Past Runs

Read every workflow file, and what it calls. Then collect the last 20 or so completed runs of each workflow, with read-only `gh run list` and `gh run view --json jobs` commands, or the equivalent for another CI service. Record:

- the wall time, median and spread;
- the time per job and per step, and the time spent queued;
- how often each workflow runs, on which events, and how often it fails or is rerun;
- which caches exist, and whether the logs show that they are used.

Leave out runs that are unfinished, cancelled, or skipped, since their times are wrong. Compare only runs of the same workflow version. If there are few runs, say so.

## 2. Find the Critical Path

Work out which jobs decide when all checks are done. Shortening any other job saves machine time but no waiting, so report the two separately.

For the slowest steps, read the logs to see why they are slow: downloads, building dependencies, compiling, or the work itself.

## 3. Find the Wins

Consider, in this order:

1. **Do not run it:** the same check in several workflows, jobs that a change cannot affect, runs replaced by a newer push, matrix entries that prove nothing extra.
2. **Reuse results:** dependency, build, and download caches, with keys that change when they should.
3. **Install less:** only what the job needs, and ready-made packages instead of source builds.
4. **Run in parallel:** split a long job when the time saved exceeds the repeated setup. Check the runner's cores before adding workers inside a job.
5. **Fail sooner:** quick checks before slow ones.
6. **Make it cheaper:** faster tools or settings.

Never weaken what CI proves without saying so. Name any check that would run less often, and where it would still run. Watch for path filters that leave a required check waiting forever, and for caches that could hide a broken install or be written by untrusted pull requests.

Check the current documentation of an action or option before suggesting it.

## 4. Estimate the Savings

Base each estimate on measured step times, and show the calculation. Give a range when it depends on something unknown, such as how often a cache is hit. Subtract the added cost, such as restoring a cache or repeating setup.

Savings overlap: after one fix, another job may become the slowest. Estimate each win alone, then all of them together in the recommended order.

## 5. Report

Start with what holds CI up, and the time until all checks finish, now and after all wins. Then rank the wins by waiting time saved, lowest risk first among equals:

| Win | Waiting time per push | Machine time per 30 days | Risk |
|---|---|---|---|
| | `7m30s -> 4m10s (-44%)` | `52h -> 31h` | |

Mark all savings as estimates. For the 30 days, use how often the project really ran CI, and state the number. Risk is high, medium, or low: how likely the change is to break CI or let a bug through.

Below the table, give each win the smallest change to the workflow as a snippet, the calculation, and what to look for in the next run. Keep wins independent, so each can be applied and committed alone. List rejected ideas in one line each.

End by asking which wins to apply. After the user pushes one, compare the new runs with the estimate when asked.
