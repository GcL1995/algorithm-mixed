#!/usr/bin/env bash
set -euo pipefail

usage() {
    echo "Usage: $0 <lang> <problem_specs_or_@manifest_file>"
    echo "Problem spec format: <id>:<slug>[:level]"
    echo "Example: $0 python '1:two-sum:easy 49:group-anagrams:medium 42:trapping-rain-water:hard 146:lru-cache:medium'"
    echo "Example: $0 cpp '1:two-sum 49:group-anagrams 42:trapping-rain-water 146:lru-cache'"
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
spec_source="$2"

root_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
problem_script="${root_dir}/scripts/new_problem.sh"
created_files=()

if [[ ! -x "$problem_script" ]]; then
    echo "Missing executable script: $problem_script"
    exit 1
fi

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

create_problem_from_spec() {
    local spec="$1"
    local problem_id problem_name level extra output created_path relative_path

    IFS=':' read -r problem_id problem_name level extra <<<"$spec"

    if [[ -n "${extra:-}" || -z "${problem_id:-}" || -z "${problem_name:-}" ]]; then
        echo "Invalid problem spec: $spec"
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
}

if [[ "$spec_source" == @* ]]; then
    manifest_path="${spec_source#@}"

    if [[ ! -f "$manifest_path" ]]; then
        echo "Manifest file not found: $manifest_path"
        exit 1
    fi

    found_spec="false"

    while IFS= read -r line || [[ -n "$line" ]]; do
        spec="${line#"${line%%[![:space:]]*}"}"
        spec="${spec%"${spec##*[![:space:]]}"}"

        if [[ -z "$spec" || "$spec" == \#* ]]; then
            continue
        fi

        found_spec="true"
        create_problem_from_spec "$spec"
    done <"$manifest_path"

    if [[ "$found_spec" != "true" ]]; then
        echo "No problem specs found in manifest: $manifest_path"
        exit 1
    fi
else
    if [[ -z "${spec_source// }" ]]; then
        echo "Problem specs cannot be empty."
        exit 1
    fi

    for spec in $spec_source; do
        create_problem_from_spec "$spec"
    done
fi

print_run_commands
