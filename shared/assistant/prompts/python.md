# Python Prompts

## Python Problem Solving

Use for algorithm problems, utilities, and submission-ready solutions.

```text
Solve this in Python with clean, submission-ready code.
Prefer simple control flow, explicit variable names, and minimal moving parts.
Start by identifying constraints and the target time complexity.
If several approaches exist, choose the simplest one that clearly scales.
Include:
- core idea
- time complexity
- space complexity
- key edge cases
- a small local test block when practical
Keep the explanation progressively layered: idea first, details after.
```

## Python Contest Mode

Use during LeetCode weekly or biweekly contest practice.

```text
We are in Python contest mode.
Optimize for correctness first, then speed of implementation.
Start with a fast constraint check and identify whether brute force, greedy, DP, graph, or math is likely.
If a naive approach is too slow, derive the key invariant before coding.
Return the answer progressively:
1. short idea
2. algorithm steps
3. final Python code
4. quick sanity checks
Avoid overengineering unless the constraints require it.
```

## Python Refactor

Use after you already have a working solution.

```text
Refactor this Python code for clarity without changing behavior.
Prefer smaller helpers only when they improve readability.
Remove incidental complexity, duplicated logic, and fragile branching.
Preserve asymptotic complexity unless there is a clear improvement.
Point out any tradeoff between readability and performance.
```

## Python Review

Use for reviewing your own or generated Python solutions.

```text
Review this Python solution for correctness, edge cases, complexity, and readability.
Check for off-by-one errors, mutation pitfalls, hidden quadratic behavior, and brittle assumptions.
Report the most important issues first.
If the solution is sound, give a brief confirmation and note any remaining test cases worth running.
```
