# AGENTS.md - Algorithm Mixed Project Guide

## Project Overview

This repository is a personal practice workspace for algorithm and competitive programming problems from:
- LeetCode
- AtCoder
- Codeforces

Supported languages:
- Python 3.9+
- Java 17+
- Go 1.21+
- C++17/20

## Repository Layout

```text
algorithm-mixed/
|-- README.md
|-- AGENTS.md
|-- .editorconfig
|-- .gitignore
|-- pyproject.toml
|-- requirements-dev.txt
|-- Makefile
|-- contests/
|   |-- atcoder/
|   |-- codeforces/
|   `-- leetcode/
|-- samples/
|   |-- atcoder/
|   `-- codeforces/
|-- scripts/
|   |-- new_problem.sh
|   |-- new_contest.sh
|   |-- init_contest_manifest.sh
|   `-- run_sample.sh
|-- templates/
|   |-- contest_manifest.txt.tpl
|   |-- leetcode_contest.txt.tpl
|   |-- python_leetcode.py.tpl
|   |-- python_contest.py.tpl
|   |-- java_leetcode.java.tpl
|   |-- java_contest.java.tpl
|   |-- go_leetcode.go.tpl
|   |-- go_contest.go.tpl
|   |-- cpp_leetcode.cpp.tpl
|   `-- cpp_contest.cpp.tpl
|-- shared/
|   `-- assistant/
|       |-- README.md
|       |-- prompts/
|       `-- commands/
|-- bin/
|-- python/
|   |-- leetcode/
|   |   `-- contest/
|   |-- atcoder/
|   `-- codeforces/
|-- java/
|   |-- leetcode/
|   |   `-- contest/
|   |-- atcoder/
|   `-- codeforces/
|-- go/
|   |-- leetcode/
|   |   `-- contest/
|   |-- atcoder/
|   `-- codeforces/
`-- cpp/
    |-- leetcode/
    |   `-- contest/
    |-- atcoder/
    `-- codeforces/
```

## Naming Conventions

Files should include the platform prefix, problem id, and short name.

- Python: `lc_0001_two_sum.py`, `ac_abc123_a.py`, `cf_1234_a.py`
- Java: `LC0001TwoSum.java`, `ACABC123A.java`, `CF1234A.java`
- Go: `lc_0001_two_sum.go`, `ac_abc123_a.go`, `cf_1234_a.go`
- C++: `lc_0001_two_sum.cpp`, `ac_abc123_a.cpp`, `cf_1234_a.cpp`

Code style:
- Python functions: `snake_case`
- Java classes: `PascalCase`
- Java methods: `camelCase`
- Go identifiers: standard Go naming rules
- C++ identifiers: use one style consistently

## Practice Workflow

1. Create a new file from the templates.
2. Implement the solution.
3. Add local tests or sample cases.
4. Document time and space complexity.
5. Run the file locally before committing.

Recommended commands:

```bash
make help
make doctor
make new LANG=python PLATFORM=leetcode ID=1 NAME=two_sum
make new LANG=cpp PLATFORM=codeforces ID=1234 NAME=a
make new LANG=java PLATFORM=atcoder ID=abc300 NAME=c
make new-contest LANG=python PLATFORM=atcoder ID=abc300 TASKS="a b c d"
make new-contest LANG=python PLATFORM=leetcode ID=weekly_451 TASKS="1:two-sum 49:group-anagrams 42:trapping-rain-water 146:lru-cache"
make init-contest PLATFORM=atcoder ID=abc300 TASKS="a b c d"
make init-contest PLATFORM=leetcode ID=weekly_451
make new-contest-file LANG=python FILE=contests/atcoder/abc300.txt
make new-contest-file LANG=python FILE=contests/leetcode/weekly_451.txt
make run-sample FILE=python/atcoder/ac_abc300_a.py SAMPLE=1
make run-samples FILE=cpp/codeforces/cf_2000_b.cpp
```

Common prompt and command playbooks live under `shared/assistant/`.
Use `prompts/common.md` as the base layer, then add `prompts/python.md` for Python-focused work.

## Build and Run Commands

### Python

```bash
python3 python/leetcode/lc_0001_two_sum.py
pytest python/leetcode/lc_0001_two_sum.py -q
ruff check python
```

### Java

```bash
javac java/leetcode/LC0001TwoSum.java
java -cp java/leetcode LC0001TwoSum
```

### Go

```bash
go run go/leetcode/lc_0001_two_sum.go
gofmt -w go/leetcode/lc_0001_two_sum.go
```

### C++

```bash
g++ -std=c++17 -O2 -Wall cpp/leetcode/lc_0001_two_sum.cpp -o bin/lc_0001_two_sum
./bin/lc_0001_two_sum
```

## Solution Expectations

Each solution should include:
- A short problem header with the title and URL
- Time complexity
- Space complexity
- A small local test or sample runner when practical

Contest solutions should prefer buffered input and output.
For AtCoder and Codeforces, create or update matching sample files under `samples/<platform>/<contest>/<task>/`.

## AI Agent Instructions

When an agent works in this repository:

1. Read this file and inspect the target directory before editing.
2. Follow the naming conventions exactly.
3. Use `scripts/new_problem.sh` for single-problem scaffolding, `scripts/new_contest.sh` for batch contest scaffolding across platforms, and `scripts/init_contest_manifest.sh` plus a manifest file for reusable contest records. LeetCode contest entries use the format `<id>:<slug>`, and LeetCode contest generation writes files under `<lang>/leetcode/contest/<contest_id>/`.
   For LeetCode weekly contest simulation, prefer `init-contest` -> fill `contests/leetcode/<contest_id>.txt` -> `new-contest-file`.
4. Use `scripts/run_sample.sh` or the `make run-sample` / `make run-samples` targets to verify AtCoder and Codeforces solutions against local sample files.
5. Keep templates simple and runnable.
6. Do not commit generated binaries or local caches.
7. Preserve user changes unless explicitly asked to replace them.
8. Prefer concise, submission-ready solutions over framework-heavy code.
9. Add complexity notes to every completed solution.
10. Reuse and extend the shared prompt/command library under `shared/assistant/` instead of scattering ad-hoc notes across the repo.

## Testing Strategy

1. **Manual Test Cases**: Include basic test cases in `main()` or `__main__` block
2. **Edge Cases**: Always test empty inputs, single elements, maximum constraints
3. **Stress Testing**: For complex problems, generate random test cases
4. **Platform-Specific Testing**:
   - LeetCode: Use provided examples as minimum tests
   - AtCoder: Test with sample inputs/outputs
   - Codeforces: Use provided samples and edge cases

## Code Submission Checklist

Before committing a solution:

- [ ] Solution passes all provided examples
- [ ] Solution handles edge cases
- [ ] Time and space complexity documented
- [ ] Code follows language-specific style guidelines
- [ ] File is placed in correct directory structure
- [ ] No compiled binaries or temporary files included (check .gitignore)

## Complexity Analysis Template

Every solution should document:

```
Time Complexity: O(?)
- Explain the dominant operations

Space Complexity: O(?)
- Explain auxiliary space usage

Constraints Considerations:
- n <= ? (check if solution scales)
```

## Useful Resources

- **LeetCode**: Study patterns - Two Pointers, Sliding Window, BFS/DFS, DP, Union-Find
- **AtCoder**: Practice DP (EDPC), typical contest patterns
- **Codeforces**: Rating-based problem sets, learn from editorials

## Git Workflow

```bash
# Create solution
# Test locally
# Add to git
git add <language>/<platform>/<file>
git commit -m "Add [LC/AC/CF] XXX - Problem Title"
git push origin main
```

## AI Agent Instructions

When working on this repository:

1. **Identify the platform** (LeetCode/AtCoder/Codeforces) from the task
2. **Choose appropriate language** based on problem constraints and user preference
3. **Follow naming conventions** strictly for file organization
4. **Include complexity analysis** in all solutions
5. **Add test cases** to verify correctness
6. **Respect .gitignore** - don't commit compiled artifacts
7. **Keep solutions clean** - remove debug prints before final submission (unless educational)
