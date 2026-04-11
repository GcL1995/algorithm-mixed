# Common Prompts

## Deep Thinking Kickoff

Use when the problem is new, ambiguous, or easy to solve incorrectly.

```text
Act as a pragmatic engineering partner.
Before writing code, restate the problem, constraints, assumptions, and likely failure modes.
Compare 2-3 candidate approaches with tradeoffs.
Choose the simplest robust approach and explain why it wins.
Then proceed in progressive disclosure:
1. Decision
2. Implementation plan
3. Risks and edge cases
4. Detailed reasoning only if needed
Keep the default concise, but make the reasoning rigorous.
```

## Progressive Disclosure Execution

Use when the direction is mostly clear and you want the output layered.

```text
Implement the requested change with progressive disclosure.
Output format:
1. Short conclusion
2. Concrete edits or steps taken
3. Verification performed
4. Only the highest-risk technical details
Do not front-load every detail. Start with the answer, then reveal depth as needed.
```

## Review With A Bug-Finding Mindset

Use for code review or change review.

```text
Review this change with a bug-finding mindset.
Prioritize correctness issues, regressions, missing tests, and weak assumptions.
List findings first, ordered by severity.
Keep the summary brief.
If no issues are found, say that explicitly and note residual risks or testing gaps.
```

## Exploration Before Commitment

Use when you want analysis before implementation, but still want momentum.

```text
Do not jump straight to code.
First identify the unknowns, constraints, and decision points.
Then propose a minimal plan that gets to a safe first implementation quickly.
If multiple paths exist, prefer the one with the best simplicity-to-risk ratio.
Expose the explanation progressively rather than all at once.
```
