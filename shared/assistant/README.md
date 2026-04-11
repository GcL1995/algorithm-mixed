# Assistant Playbooks

This directory stores reusable prompts and command references for day-to-day work in this repository.

## Philosophy

- Deep thinking first: clarify the problem, constraints, alternatives, and risks before coding.
- Progressive disclosure: lead with the decision and next action, then reveal deeper reasoning only when needed.
- Python first: keep the common layer stable, and add language-specific layers as work expands.

## Recommended usage order

1. Start with [prompts/common.md](/Users/guocheng/git_projects/algorithm-mixed/shared/assistant/prompts/common.md).
2. Add [prompts/python.md](/Users/guocheng/git_projects/algorithm-mixed/shared/assistant/prompts/python.md) for Python-heavy work.
3. Use [commands/common.md](/Users/guocheng/git_projects/algorithm-mixed/shared/assistant/commands/common.md) for repo-wide operations.
4. Use [commands/python.md](/Users/guocheng/git_projects/algorithm-mixed/shared/assistant/commands/python.md) for Python problem solving and LeetCode contest simulation.

## Extension rule

- Put cross-language guidance in `common`.
- Put language-specific guidance in `python`, `go`, `java`, or `cpp`.
- When you expand to another language, mirror the current structure:
  - `prompts/go.md`
  - `commands/go.md`

## Current files

- [prompts/common.md](/Users/guocheng/git_projects/algorithm-mixed/shared/assistant/prompts/common.md)
- [prompts/python.md](/Users/guocheng/git_projects/algorithm-mixed/shared/assistant/prompts/python.md)
- [commands/common.md](/Users/guocheng/git_projects/algorithm-mixed/shared/assistant/commands/common.md)
- [commands/python.md](/Users/guocheng/git_projects/algorithm-mixed/shared/assistant/commands/python.md)
