---
name: optimize
description: Measure program performance and find optimizations backed by measurements. Use for benchmarking, comparing the speed or memory use of implementations, writing or fixing a benchmark script, explaining why code is slow, or making it faster, including short requests such as "benchmark this", "is this faster?", or "can we optimize this further?". Do not use for scoring model quality on evaluation datasets.
---

# Optimize

Measure first, change one thing at a time, and keep only what the numbers support.

## 1. Pick the Mode

| Request | Do |
|---|---|
| Benchmark, compare, or explain | Measure and report. Leave the source unchanged. |
| Suggest optimizations | Profile, then rank the ideas. Test them in a scratch copy, not in the working tree. |
| Optimize or make faster | Apply the changes that measurably help, within the constraints given. |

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
