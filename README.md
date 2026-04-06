# algorithm-mixed

Multi-language algorithm practice repository for LeetCode, AtCoder, and Codeforces.

## Quick Start

```bash
make help
make doctor
make new LANG=python PLATFORM=leetcode ID=1 NAME=two_sum LEVEL=easy
python3 python/leetcode/easy/lc_0001_two_sum.py
```

## Repository Layout

```text
algorithm-mixed/
|-- AGENTS.md
|-- README.md
|-- .editorconfig
|-- .gitignore
|-- pyproject.toml
|-- requirements-dev.txt
|-- Makefile
|-- scripts/
|   `-- new_problem.sh
|-- templates/
|   |-- python_leetcode.py.tpl
|   |-- python_contest.py.tpl
|   |-- java_leetcode.java.tpl
|   |-- java_contest.java.tpl
|   |-- go_leetcode.go.tpl
|   |-- go_contest.go.tpl
|   |-- cpp_leetcode.cpp.tpl
|   `-- cpp_contest.cpp.tpl
|-- bin/
|-- python/
|   |-- leetcode/
|   |   |-- easy/
|   |   |-- medium/
|   |   `-- hard/
|   |-- atcoder/
|   `-- codeforces/
|-- java/
|   |-- leetcode/
|   |-- atcoder/
|   `-- codeforces/
|-- go/
|   |-- leetcode/
|   |-- atcoder/
|   `-- codeforces/
`-- cpp/
    |-- leetcode/
    |-- atcoder/
    `-- codeforces/
```

## Naming Rules

- Python: `lc_0001_two_sum.py`, `ac_abc123_a.py`, `cf_1234_a.py`
- Java: `LC0001TwoSum.java`, `ACABC123A.java`, `CF1234A.java`
- Go: `lc_0001_two_sum.go`, `ac_abc123_a.go`, `cf_1234_a.go`
- C++: `lc_0001_two_sum.cpp`, `ac_abc123_a.cpp`, `cf_1234_a.cpp`

## Common Commands

```bash
# Show helper targets
make help

# Check local toolchain availability
make doctor

# Create a new problem from templates
make new LANG=python PLATFORM=leetcode ID=1 NAME=two_sum LEVEL=easy
make new LANG=cpp PLATFORM=codeforces ID=1234 NAME=a
make new LANG=java PLATFORM=atcoder ID=abc300 NAME=c

# Run files
make run-python FILE=python/leetcode/easy/lc_0001_two_sum.py
make run-go FILE=go/leetcode/lc_0001_two_sum.go
make run-java FILE=java/leetcode/LC0001TwoSum.java
make run-cpp FILE=cpp/leetcode/lc_0001_two_sum.cpp
```

## Python Tooling

`pyproject.toml` contains lightweight `ruff` and `pytest` settings. If you want the dev tools locally:

```bash
python3 -m pip install -r requirements-dev.txt
ruff check python
pytest
```

## Practice Notes

- Add time and space complexity to every solution.
- Keep local tests or sample cases in the file while practicing.
- Do not commit compiled binaries. Only keep `bin/.gitkeep`.
- Prefer the provided templates for consistent structure across languages.
