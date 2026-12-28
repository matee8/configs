---
name: test-audit
description: Audit a project's test suite for slow, flaky, redundant, or meaningless tests, and report which to keep, trim, or delete, without editing anything. Use when tests are slow, flaky, or full of junk, when asked to purge or clean up tests, or to find out which tests are worth having. For slow CI pipelines, use ci-audit instead.
---

# Test Audit

Find which tests earn their cost. The result is a report: do not edit or delete tests, and leave git to the user.

## 1. Take a Baseline

- Find the project's own test commands, in its instructions and CI configuration. Note what CI runs that a local run does not.
- Run the full suite 3 times, one run at a time, with nothing else heavy running. Record the total time, the time per test, and every failure. If one run takes more than 10 minutes, ask before the other two.
- Rerun only the tests whose result or time varied, up to 10 times, alone and in a different order, to separate flaky tests from tests that depend on others.
- Record coverage once, if the project already measures it.

## 2. Find the Tests That Proved Useful

Look back over the last 30 days, or further when there is little history:

- **CI:** failed runs and their logs, using read-only `gh` commands. Note which failures passed on a rerun without a change.
- **Agent sessions:** test failures in past transcripts. Follow the evidence section of the [session audit](../session-audit/SKILL.md) for where they are and how to read them safely.
- **History:** tests added together with a bug fix.

A test is **proven** when it failed because the code was wrong, and the code was then fixed. A failure that was fixed by changing the test counts against it. Say how much history was available: little history means that few tests can be proven, not that the rest are useless.

## 3. Judge the Rest

Read every remaining test in full, with the code it tests, against the test section of the [slop catalog](../shared/code-slop.md) and the testing section of the [code philosophy](../shared/code-philosophy.md). For a large suite, split the files between subagents, at most 6 at a time, which only read.

Mark each test:

- **Keep:** it is proven, or it is the only check on behavior that matters.
- **Trim:** it is useful, but slow, flaky, or larger than it needs to be. Name the fix.
- **Delete:** it cannot fail, repeats another test or what the types already guarantee, tests the framework or a mock, or checks that something removed is still gone.

Flaky is a reason to fix a test, not to delete it: it may be showing a real bug.

## 4. Prove the Deletions

Before recommending a deletion, name what still covers the behavior, or why the behavior needs no test. Then check the claim in a scratch copy, never in the working tree: break the tested code on purpose, and see which tests fail.

- If only the test marked for deletion fails, keep it.
- If it still passes, it does not protect that behavior.

Check every deletion that is not obvious from reading. Run these one at a time, using only the tests involved.

## 5. Report

Start with the verdict: how healthy the suite is, and the change that matters most. Then compare:

| | Now | After (estimated) |
|---|---|---|
| Tests | | |
| Total time | | |
| Flaky tests | | |
| Coverage | | |

Then list:

- deletions and trims in groups that can be applied and committed alone, each with its location, reason, evidence, time saved, and risk (high, medium, or low);
- the proven tests, with what each one caught;
- flaky tests, with their likely cause;
- important behavior that has no useful test;
- bugs found along the way, first if there are any.

Do not aim for a number of deletions. If the slow part is setup, fixtures, or a few tests, say so, since deleting many fast tests saves little.

End by asking which groups to apply. Afterwards, run the full suite 3 times again, and report the real numbers against the baseline.
