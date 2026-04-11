# Common Commands

## Repository discovery

```bash
make help
make doctor
find . -maxdepth 3 -type d | sort
rg --files | sort
git status --short
git diff --stat
```

## Single-problem scaffolding

```bash
make new LANG=python PLATFORM=leetcode ID=1 NAME=two_sum
make new LANG=java PLATFORM=atcoder ID=abc300 NAME=c
make new LANG=cpp PLATFORM=codeforces ID=2000 NAME=a
```

## Contest scaffolding

Reusable manifest flow:

```bash
make init-contest PLATFORM=atcoder ID=abc300 TASKS="a b c d"
make init-contest PLATFORM=codeforces ID=2000 TASKS="a b c d e"
make init-contest PLATFORM=leetcode ID=weekly_496
```

Generate from manifest:

```bash
make new-contest-file LANG=python FILE=contests/atcoder/abc300.txt
make new-contest-file LANG=cpp FILE=contests/codeforces/2000.txt
make new-contest-file LANG=python FILE=contests/leetcode/weekly_496.txt
```

Direct batch generation:

```bash
make new-contest LANG=python PLATFORM=atcoder ID=abc300 TASKS="a b c d"
make new-contest LANG=cpp PLATFORM=codeforces ID=2000 TASKS="a b c d e"
make new-contest LANG=python PLATFORM=leetcode ID=weekly_496 TASKS="3190:slug-one 3191:slug-two"
```

## Verification

AtCoder / Codeforces samples:

```bash
make run-sample FILE=python/atcoder/ac_abc300_a.py SAMPLE=1
make run-samples FILE=cpp/codeforces/cf_2000_b.cpp
```

Language runners:

```bash
make run-python FILE=python/leetcode/lc_0001_two_sum.py
make run-go FILE=go/leetcode/lc_0001_two_sum.go
make run-java FILE=java/leetcode/LC0001TwoSum.java
make run-cpp FILE=cpp/leetcode/lc_0001_two_sum.cpp
```
