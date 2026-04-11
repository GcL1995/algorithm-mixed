#!/usr/bin/env bash
set -euo pipefail

usage() {
    echo "Usage: $0 <file> [sample_number|all]"
    echo "Example: $0 python/atcoder/ac_abc300_a.py"
    echo "Example: $0 cpp/codeforces/cf_2000_b.cpp 2"
    echo "Example: $0 java/atcoder/ACABC300C.java all"
}

lower() {
    printf '%s' "$1" | tr '[:upper:]' '[:lower:]'
}

to_relative_path() {
    local path="$1"

    if [[ "$path" == "$root_dir/"* ]]; then
        printf '%s' "${path#$root_dir/}"
    else
        printf '%s' "$path"
    fi
}

cleanup() {
    if [[ -n "${temp_dir:-}" && -d "${temp_dir:-}" ]]; then
        rm -rf "$temp_dir"
    fi
}

extract_url() {
    sed -n 's#.*\(https://[^"[:space:]]*\).*#\1#p' "$file" | head -n 1
}

detect_problem_meta() {
    local url task_name

    url="$(extract_url)"

    if [[ "$url" =~ ^https://atcoder\.jp/contests/([^/]+)/tasks/([^[:space:]/]+)$ ]]; then
        platform="atcoder"
        contest_id="$(lower "${BASH_REMATCH[1]}")"
        task_name="$(lower "${BASH_REMATCH[2]}")"

        if [[ "$task_name" == "${contest_id}_"* ]]; then
            task_id="${task_name#${contest_id}_}"
            return
        fi
    fi

    if [[ "$url" =~ ^https://codeforces\.com/problemset/problem/([^/]+)/([^[:space:]/]+)$ ]]; then
        platform="codeforces"
        contest_id="$(lower "${BASH_REMATCH[1]}")"
        task_id="$(lower "${BASH_REMATCH[2]}")"
        return
    fi

    if [[ "$url" =~ ^https://leetcode\.com/problems/ ]]; then
        echo "LeetCode files are not driven by stdin/stdout samples in this repository."
        echo "Use local tests in the source file instead."
        exit 1
    fi

    echo "Could not infer contest metadata from file header URL: $file"
    exit 1
}

prepare_runner() {
    case "$extension" in
        py)
            ;;
        go)
            go_cache="${temp_dir}/go-cache"
            mkdir -p "$go_cache"
            ;;
        java)
            java_build="${temp_dir}/java-build"
            mkdir -p "$java_build"
            javac -d "$java_build" "$file"
            java_class="$(basename "$file" .java)"
            ;;
        cpp)
            cpp_binary="${temp_dir}/program"
            g++ -std=c++17 -O2 -Wall "$file" -o "$cpp_binary"
            ;;
        *)
            echo "Unsupported file extension: .$extension"
            exit 1
            ;;
    esac
}

run_program() {
    case "$extension" in
        py)
            python3 "$file"
            ;;
        go)
            GOCACHE="$go_cache" GO111MODULE=off go run "$file"
            ;;
        java)
            java -cp "$java_build" "$java_class"
            ;;
        cpp)
            "$cpp_binary"
            ;;
    esac
}

normalize_output() {
    sed 's/[[:space:]]*$//' "$1" >"$2"
}

run_one_sample() {
    local sample_name="$1"
    local input_file="$2"
    local expected_file="$3"
    local actual_file normalized_actual normalized_expected

    actual_file="${temp_dir}/${sample_name}.actual"
    normalized_actual="${temp_dir}/${sample_name}.actual.norm"
    normalized_expected="${temp_dir}/${sample_name}.expected.norm"

    echo "Running ${sample_name}"
    echo "Input: $(to_relative_path "$input_file")"

    if ! run_program <"$input_file" >"$actual_file"; then
        echo "Execution failed for ${sample_name}"
        return 1
    fi

    if [[ ! -f "$expected_file" || ! -s "$expected_file" ]]; then
        echo "Expected output: $(to_relative_path "$expected_file") (missing or empty)"
        echo "Actual output:"
        cat "$actual_file"
        return 0
    fi

    normalize_output "$actual_file" "$normalized_actual"
    normalize_output "$expected_file" "$normalized_expected"

    echo "Expected output: $(to_relative_path "$expected_file")"

    if cmp -s "$normalized_actual" "$normalized_expected"; then
        echo "Result: PASS"
        return 0
    fi

    echo "Result: FAIL"
    diff -u "$expected_file" "$actual_file" || true
    return 1
}

if [[ $# -lt 1 || $# -gt 2 ]]; then
    usage
    exit 1
fi

root_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
file="$1"
sample_selector="${2:-1}"
extension="${file##*.}"
platform=""
contest_id=""
task_id=""
temp_dir="$(mktemp -d "${TMPDIR:-/tmp}/algorithm_mixed_run_sample.XXXXXX")"
trap cleanup EXIT

if [[ ! -f "$file" ]]; then
    echo "File not found: $file"
    exit 1
fi

detect_problem_meta

sample_dir="${root_dir}/samples/${platform}/${contest_id}/${task_id}"

if [[ ! -d "$sample_dir" ]]; then
    echo "Sample directory not found: $(to_relative_path "$sample_dir")"
    exit 1
fi

prepare_runner

sample_inputs=()

if [[ "$sample_selector" == "all" ]]; then
    while IFS= read -r input_file; do
        sample_inputs+=("$input_file")
    done < <(find "$sample_dir" -maxdepth 1 -type f -name 'sample*.in' | sort)

    if [[ ${#sample_inputs[@]} -eq 0 ]]; then
        echo "No sample input files found in $(to_relative_path "$sample_dir")"
        exit 1
    fi
else
    input_file="${sample_dir}/sample${sample_selector}.in"

    if [[ ! -f "$input_file" ]]; then
        echo "Sample input file not found: $(to_relative_path "$input_file")"
        exit 1
    fi

    sample_inputs+=("$input_file")
fi

status=0

for input_file in "${sample_inputs[@]}"; do
    sample_name="$(basename "$input_file" .in)"
    expected_file="${sample_dir}/${sample_name}.out"

    if ! run_one_sample "$sample_name" "$input_file" "$expected_file"; then
        status=1
    fi

    echo
done

exit "$status"
