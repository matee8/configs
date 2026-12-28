---
name: optimize
description: Measure program performance and find optimizations backed by measurements. Use for benchmarking, comparing the speed or memory use of implementations, writing or fixing a benchmark script, explaining why code is slow, or making it faster, including short requests such as "benchmark this", "is this faster?", "can we optimize this further?", or "hunt for performance wins" across a whole project. Do not use for scoring model quality on evaluation datasets.
---

# Optimize

Measure first, change one thing at a time, and keep only what the numbers support.

## 1. Pick the Mode

| Request | Do |
|---|---|
| Benchmark, compare, or explain | Measure and report. Leave the source unchanged. |
| Suggest optimizations | Profile, then rank the ideas. Test them in a scratch copy, not in the working tree. |
| Optimize or make faster | Apply the changes that measurably help, within the constraints given. |
| Hunt for wins across a project | Follow [Win Hunt](#win-hunt). Leave the source unchanged. |

Respect stated constraints, such as keeping the algorithm, avoiding `unsafe`, or adding no dependencies. If the best option breaks one, describe it instead of applying it.

## 2. Set Up a Fair Measurement

- Reuse the project's benchmark script and conventions when they exist. Otherwise write the shortest script that answers the question.
- Use an optimized build, and record the exact build and run commands.
- Use realistic input. Tiny inputs mostly measure startup.
- State what is timed. By default, time the computation without input reading and output printing, and report whole-process time separately when it matters.
- State whether runs are cold (a fresh process each time) or warm (repeated in one process). Never compare one with the other.
- Make sure the work really happens: lazy evaluation, dead-code elimination, and caching can all produce impressive but false timings.
- Before comparing speed, check that every variant produces the same correct output. A faster wrong answer is a bug.

## 3. Measure

- Take a baseline before changing anything.
- Repeat runs until the spread is small compared with the difference. Report the mean, standard deviation, and number of runs.
- Run variants on the same machine under the same conditions, one at a time. Alternate them when the machine is noisy.
- If a run is far slower than expected, or fails, investigate it before collecting more numbers.

## 4. Find and Test Optimizations

1. Profile to find where the time goes. Do not guess from reading the code.
2. Consider improvements in this order: a better algorithm, less work, better data layout and fewer allocations, then low-level tuning.
3. Change one thing, verify the output, and measure against the previous best.
4. Drop changes whose gain is within the noise, or too small to justify the added complexity.
5. Stop when the remaining ideas are not worth their cost, and say so.

Read the [code philosophy](../shared/code-philosophy.md) when weighing speed against readability.

## 5. Report

Lead with the answer, then a table:

| Variant | Mean ± SD | Runs | Speedup | Output matches |
|---|---|---|---|---|

Below it, state what was timed, cold or warm, the input, and the commands to reproduce it. Separate measured results from explanations that were not tested. List rejected ideas in one line each, so they are not tried again.

## Win Hunt

A search of the whole project for large performance wins, in rounds. The steps above still apply to every measurement.

1. **Baseline.** Find the workloads that matter to users: the main commands, startup, and the largest realistic input. If they are unclear, ask. Measure time and peak memory, and profile each one. The share of time a part takes limits what fixing it can save.
2. **Look for ideas.** Give subagents, at most 6 at a time, different areas, such as algorithms, input and output, memory, startup, concurrency, and dependencies. Give them the profiles. They only read, and return ideas with the location, the reason, and the expected saving. They do not run builds or benchmarks, which would disturb each other.
3. **Test.** Merge duplicates, rank the ideas by expected saving, and test the promising ones in scratch copies, one at a time.
4. **Challenge.** Give each measured win to a different subagent, told to prove it wrong: an unfair measurement, different output, unrealistic input, or a case that gets slower. Run the checks it asks for yourself. Keep only the wins that survive.
5. **Report the round,** then ask before starting another. Give the next round the ideas already tried, so that it looks elsewhere. After two rounds in a row without a new win, recommend stopping.

A win is any gain clearly above the noise and worth its added complexity. Mark those of 10x or more, and say whether that is for the whole workload or only one part. Finding none is a valid result: never stretch a number to report one.

Rank the wins in the report by the time or memory saved on the whole workload, each with its risk (high, medium, or low). Keep them independent, so that each can be applied and committed alone, and say which ones overlap. End by asking which to apply.
