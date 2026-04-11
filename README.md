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
|   |-- init_leetcode_contest_manifest.sh
|   |-- new_leetcode_contest.sh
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

# Create contest problems in batch (default: a b c d)
make new-contest LANG=python PLATFORM=atcoder ID=abc300 TASKS="a b c d"
make new-contest LANG=cpp PLATFORM=codeforces ID=2000 TASKS="a b c d e"

# Create a contest manifest, then generate from that file
make init-contest PLATFORM=atcoder ID=abc300 TASKS="a b c d"
make new-contest-file LANG=python FILE=contests/atcoder/abc300.txt

# Create LeetCode problems in batch
make new-lc-contest LANG=python PROBLEMS="1:two-sum:easy 49:group-anagrams:medium 42:trapping-rain-water:hard 146:lru-cache:medium"

# Create a LeetCode contest manifest, then generate from that file
make init-lc-contest CONTEST=weekly_451
make new-lc-contest-file LANG=python FILE=contests/leetcode/weekly_451.txt

# Run contest samples
make run-sample FILE=python/atcoder/ac_abc300_a.py SAMPLE=1
make run-samples FILE=cpp/codeforces/cf_2000_b.cpp

# Run files
make run-python FILE=python/leetcode/easy/lc_0001_two_sum.py
make run-go FILE=go/leetcode/lc_0001_two_sum.go
make run-java FILE=java/leetcode/LC0001TwoSum.java
make run-cpp FILE=cpp/leetcode/lc_0001_two_sum.cpp
```

## Usage Guide

### Create a single problem

Use `make new` when you only want one file:

```bash
make new LANG=python PLATFORM=leetcode ID=1 NAME=two_sum LEVEL=easy
make new LANG=java PLATFORM=atcoder ID=abc300 NAME=c
make new LANG=cpp PLATFORM=codeforces ID=2000 NAME=a
```

For AtCoder and Codeforces, single-problem scaffolding also creates empty sample files:

```text
samples/atcoder/abc300/c/sample1.in
samples/atcoder/abc300/c/sample1.out
```

### Create A B C D templates for a contest

If you want to prepare one whole contest in advance and then fill in each problem later, use `make new-contest`.

AtCoder example:

```bash
make new-contest LANG=python PLATFORM=atcoder ID=abc300 TASKS="a b c d"
```

This will create:

```text
python/atcoder/ac_abc300_a.py
python/atcoder/ac_abc300_b.py
python/atcoder/ac_abc300_c.py
python/atcoder/ac_abc300_d.py
```

Codeforces example:

```bash
make new-contest LANG=cpp PLATFORM=codeforces ID=2000 TASKS="a b c d"
```

This will create:

```text
cpp/codeforces/cf_2000_a.cpp
cpp/codeforces/cf_2000_b.cpp
cpp/codeforces/cf_2000_c.cpp
cpp/codeforces/cf_2000_d.cpp
```

If you omit `TASKS`, the script defaults to `a b c d`:

```bash
./scripts/new_contest.sh python atcoder abc300
./scripts/new_contest.sh go codeforces 2000
```

You can also generate more tasks when needed:

```bash
make new-contest LANG=go PLATFORM=atcoder ID=abc300 TASKS="a b c d e f g"
```

The batch script prints the matching `make run-*` commands after generation, so you can copy the exact command for the problem you want to debug.
It also auto-creates sample files for each task:

```text
samples/atcoder/abc300/a/sample1.in
samples/atcoder/abc300/a/sample1.out
samples/atcoder/abc300/b/sample1.in
samples/atcoder/abc300/b/sample1.out
```

### Keep one manifest file per AtCoder or Codeforces contest

If you want a reusable local record for one contest, initialize a manifest first:

```bash
make init-contest PLATFORM=atcoder ID=abc300
make init-contest PLATFORM=codeforces ID=2000 TASKS="a b c d e"
```

This creates files such as:

```text
contests/atcoder/abc300.txt
contests/codeforces/2000.txt
```

The manifest format is one task id per line:

```text
a
b
c
d
```

Then generate all source files from the manifest:

```bash
make new-contest-file LANG=python FILE=contests/atcoder/abc300.txt
make new-contest-file LANG=cpp FILE=contests/codeforces/2000.txt
```

You can also call the script directly:

```bash
./scripts/new_contest.sh python @contests/atcoder/abc300.txt
./scripts/new_contest.sh go @contests/codeforces/2000.txt
```

Notes:

- blank lines and lines starting with `#` are ignored
- `platform` and `contest_id` are inferred from the manifest path
- generated file names still follow the repository naming convention
- the batch script also prints `make run-sample` commands for the generated files

### Create 4 LeetCode contest templates

LeetCode is different from AtCoder and Codeforces:

- the repository naming rule requires the real problem id
- the file name also needs the problem slug
- Python files also need the difficulty directory: `easy`, `medium`, or `hard`

So the LeetCode batch script uses this format:

```text
<id>:<slug>[:level]
```

For a weekly or biweekly contest, collect the 4 real problems first, then run:

```bash
make new-lc-contest LANG=python PROBLEMS="1:two-sum:easy 49:group-anagrams:medium 42:trapping-rain-water:hard 146:lru-cache:medium"
```

This will create:

```text
python/leetcode/easy/lc_0001_two_sum.py
python/leetcode/medium/lc_0049_group_anagrams.py
python/leetcode/hard/lc_0042_trapping_rain_water.py
python/leetcode/medium/lc_0146_lru_cache.py
```

For Java / Go / C++, difficulty is optional and ignored because those languages do not use `easy/medium/hard` subdirectories:

```bash
make new-lc-contest LANG=cpp PROBLEMS="1:two-sum 49:group-anagrams 42:trapping-rain-water 146:lru-cache"
```

You can also call the script directly:

```bash
./scripts/new_leetcode_contest.sh python "1:two-sum:easy 49:group-anagrams:medium 42:trapping-rain-water:hard 146:lru-cache:medium"
```

### Keep one manifest file per LeetCode contest

If you want to manage one weekly or biweekly contest as a reusable local record, initialize a manifest first:

```bash
make init-lc-contest CONTEST=weekly_451
```

This creates:

```text
contests/leetcode/weekly_451.txt
```

Then fill it with one problem per line:

```text
1:two-sum:easy
49:group-anagrams:medium
42:trapping-rain-water:hard
146:lru-cache:medium
```

After that, generate all source files from the manifest:

```bash
make new-lc-contest-file LANG=python FILE=contests/leetcode/weekly_451.txt
make new-lc-contest-file LANG=cpp FILE=contests/leetcode/weekly_451.txt
```

You can also call the script directly with `@manifest_path`:

```bash
./scripts/new_leetcode_contest.sh python @contests/leetcode/weekly_451.txt
```

Notes:

- use the official LeetCode slug form such as `two-sum` or `maximum-subarray`
- the script will normalize hyphens into the repository naming style automatically
- for Python, if `:level` is omitted, it defaults to `medium`
- manifest files ignore blank lines and lines starting with `#`
- the batch script prints the matching `make run-*` commands after generation

### Fill sample input and output, then run locally

For AtCoder and Codeforces, each scaffolded problem gets this structure:

```text
samples/atcoder/abc300/a/sample1.in
samples/atcoder/abc300/a/sample1.out
```

You can add more cases with the same naming pattern:

```text
sample2.in
sample2.out
sample3.in
sample3.out
```

Then run one sample:

```bash
make run-sample FILE=python/atcoder/ac_abc300_a.py SAMPLE=1
make run-sample FILE=java/atcoder/ACABC300B.java SAMPLE=2
```

Or run all available sample cases under the matching sample directory:

```bash
make run-samples FILE=cpp/codeforces/cf_2000_c.cpp
make run-samples FILE=go/atcoder/ac_abc300_d.go
```

Behavior:

- the runner infers the sample directory from the problem file header URL
- for Java and C++, compilation happens automatically before execution
- for Go, the runner uses a temporary build cache
- if `sampleN.out` is empty, the runner prints the actual output without failing the run
- LeetCode is intentionally excluded from `run-sample`; keep local tests in the source file

### Run and debug after scaffolding

After the files are created, run them with the existing language-specific targets:

```bash
make run-python FILE=python/atcoder/ac_abc300_a.py
make run-go FILE=go/codeforces/cf_2000_b.go
make run-java FILE=java/atcoder/ACABC300C.java
make run-cpp FILE=cpp/codeforces/cf_2000_d.cpp
```

For Python files, you can also lint or test them directly:

```bash
make lint-python FILE=python/atcoder/ac_abc300_a.py
make format-python FILE=python/atcoder/ac_abc300_a.py
make test-python FILE=python/atcoder/ac_abc300_a.py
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
