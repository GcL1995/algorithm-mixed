#!/usr/bin/env bash
set -euo pipefail

usage() {
    echo "Usage: $0 <lang> <platform> <contest_id> [tasks]"
    echo "Usage: $0 <lang> @contests/<platform>/<contest_id>.txt"
    echo "Example: $0 python atcoder abc300 'a b c d'"
    echo "Example: $0 cpp codeforces 2000 'a b c d e'"
    echo "Example: $0 python leetcode weekly_451 '1:two-sum:easy 49:group-anagrams:medium'"
    echo "Example: $0 python @contests/atcoder/abc300.txt"
    echo "Example: $0 python @contests/leetcode/weekly_451.txt"
}

lower() {
    printf '%s' "$1" | tr '[:upper:]' '[:lower:]'
}

if [[ $# -lt 2 ]]; then
    usage
    exit 1
fi

lang="$(lower "$1")"
root_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
problem_script="${root_dir}/scripts/new_problem.sh"
created_files=()

if [[ ! -x "$problem_script" ]]; then
    echo "Missing executable script: $problem_script"
    exit 1
fi

validate_platform() {
    case "$1" in
        atcoder|codeforces|leetcode) ;;
        *)
            echo "Unsupported platform for contest scaffolding: $1"
            echo "Use atcoder, codeforces, or leetcode."
            exit 1
            ;;
    esac
}

to_relative_path() {
    local path="$1"

    if [[ "$path" == "$root_dir/"* ]]; then
        printf '%s' "${path#$root_dir/}"
    else
        printf '%s' "$path"
    fi
}

run_target() {
    case "$lang" in
        python) printf '%s' "run-python" ;;
        java) printf '%s' "run-java" ;;
        go) printf '%s' "run-go" ;;
        cpp) printf '%s' "run-cpp" ;;
    esac
}

create_task() {
    local task="$1"
    local output created_path relative_path

    output="$("$problem_script" "$lang" "$platform" "$contest_id" "$task")"
    printf '%s\n' "$output"

    created_path="$(printf '%s\n' "$output" | sed -n 's/^Created //p' | tail -n 1)"

    if [[ -n "$created_path" ]]; then
        relative_path="$(to_relative_path "$created_path")"
        created_files+=("$relative_path")
    fi
}

create_problem_from_spec() {
    local spec="$1"
    local problem_id problem_name level extra output created_path relative_path

    IFS=':' read -r problem_id problem_name level extra <<<"$spec"

    if [[ -n "${extra:-}" || -z "${problem_id:-}" || -z "${problem_name:-}" ]]; then
        echo "Invalid LeetCode task spec: $spec"
        echo "Expected format: <id>:<slug>[:level]"
        exit 1
    fi

    if [[ "$lang" == "python" ]]; then
        output="$("$problem_script" "$lang" leetcode "$problem_id" "$problem_name" "${level:-medium}")"
    else
        output="$("$problem_script" "$lang" leetcode "$problem_id" "$problem_name")"
    fi

    printf '%s\n' "$output"

    created_path="$(printf '%s\n' "$output" | sed -n 's/^Created //p' | tail -n 1)"

    if [[ -n "$created_path" ]]; then
        relative_path="$(to_relative_path "$created_path")"
        created_files+=("$relative_path")
    fi
}

create_entry() {
    local entry="$1"

    case "$platform" in
        leetcode) create_problem_from_spec "$entry" ;;
        *) create_task "$entry" ;;
    esac
}

print_run_commands() {
    local target file

    if [[ ${#created_files[@]} -eq 0 ]]; then
        return
    fi

    target="$(run_target)"
    echo
    echo "Run commands:"

    for file in "${created_files[@]}"; do
        echo "make ${target} FILE=${file}"
    done

    if [[ "$platform" == "leetcode" ]]; then
        return
    fi

    echo
    echo "Sample commands:"

    for file in "${created_files[@]}"; do
        echo "make run-sample FILE=${file} SAMPLE=1"
    done
}

if [[ "$2" == @* ]]; then
    if [[ $# -ne 2 ]]; then
        usage
        exit 1
    fi

    manifest_path="${2#@}"

    if [[ ! -f "$manifest_path" ]]; then
        echo "Manifest file not found: $manifest_path"
        exit 1
    fi

    platform="$(lower "$(basename "$(dirname "$manifest_path")")")"
    contest_id="$(lower "$(basename "$manifest_path")")"
    contest_id="${contest_id%.txt}"
    validate_platform "$platform"

    found_entry="false"

    while IFS= read -r line || [[ -n "$line" ]]; do
        entry="${line#"${line%%[![:space:]]*}"}"
        entry="${entry%"${entry##*[![:space:]]}"}"

        if [[ -z "$entry" || "$entry" == \#* ]]; then
            continue
        fi

        found_entry="true"
        create_entry "$entry"
    done <"$manifest_path"

    if [[ "$found_entry" != "true" ]]; then
        echo "No contest entries found in manifest: $manifest_path"
        exit 1
    fi
else
    if [[ $# -lt 3 ]]; then
        usage
        exit 1
    fi

    platform="$(lower "$2")"
    contest_id="$(lower "$3")"
    validate_platform "$platform"

    entries="${4-}"

    if [[ "$platform" == "leetcode" ]]; then
        if [[ -z "${entries// }" ]]; then
            echo "LeetCode contest entries cannot be empty."
            echo "Use task specs like: 1:two-sum:easy 49:group-anagrams:medium"
            exit 1
        fi
    elif [[ -z "${entries// }" ]]; then
        entries="a b c d"
    fi

    for entry in $entries; do
        create_entry "$entry"
    done
fi

print_run_commands
