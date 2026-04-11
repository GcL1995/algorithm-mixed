# Python Commands

## Python single-problem workflow

Create a new LeetCode file:

```bash
make new LANG=python PLATFORM=leetcode ID=1 NAME=two_sum
```

Run, test, lint, and format:

```bash
make run-python FILE=python/leetcode/lc_0001_two_sum.py
make test-python FILE=python/leetcode/lc_0001_two_sum.py
make lint-python FILE=python/leetcode/lc_0001_two_sum.py
make format-python FILE=python/leetcode/lc_0001_two_sum.py
```

## Python LeetCode weekly contest workflow

1. Create the manifest:

```bash
make init-contest PLATFORM=leetcode ID=weekly_496
```

2. Fill `contests/leetcode/weekly_496.txt`:

```text
3190:find-minimum-operations-to-make-all-elements-divisible-by-three
3191:minimum-operations-to-make-binary-array-elements-equal-to-one-i
3192:minimum-operations-to-make-binary-array-elements-equal-to-one-ii
3193:count-the-number-of-inversions
```

3. Generate the contest files:

```bash
make new-contest-file LANG=python FILE=contests/leetcode/weekly_496.txt
```

4. Run one contest problem:

```bash
make run-python FILE=python/leetcode/contest/weekly_496/lc_3190_find_minimum_operations_to_make_all_elements_divisible_by_three.py
```

Skip the manifest if you already know all tasks:

```bash
make new-contest LANG=python PLATFORM=leetcode ID=weekly_496 TASKS="3190:find-minimum-operations-to-make-all-elements-divisible-by-three 3191:minimum-operations-to-make-binary-array-elements-equal-to-one-i 3192:minimum-operations-to-make-binary-array-elements-equal-to-one-ii 3193:count-the-number-of-inversions"
```

## Python AtCoder / Codeforces workflow

Create a single problem:

```bash
make new LANG=python PLATFORM=atcoder ID=abc300 NAME=a
make new LANG=python PLATFORM=codeforces ID=2000 NAME=b
```

Run local samples:

```bash
make run-sample FILE=python/atcoder/ac_abc300_a.py SAMPLE=1
make run-samples FILE=python/codeforces/cf_2000_b.py
```

## Direct script entry points

Use these when you want the raw script interface rather than the Makefile wrapper:

```bash
./scripts/new_problem.sh python leetcode 1 two_sum
./scripts/new_contest.sh python leetcode weekly_496 "3190:slug-one 3191:slug-two"
./scripts/new_contest.sh python @contests/leetcode/weekly_496.txt
```
