#!/usr/bin/env bash
set -euo pipefail

usage() {
    echo "Usage: $0 <lang> <platform> <contest_id> [tasks]"
    echo "Usage: $0 <lang> @contests/<platform>/<contest_id>.txt"
    echo "Example: $0 python atcoder abc300 'a b c d'"
    echo "Example: $0 cpp codeforces 2000 'a b c d e'"
    echo "Example: $0 python @contests/atcoder/abc300.txt"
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
        atcoder|codeforces) ;;
        *)
            echo "Unsupported platform for contest scaffolding: $1"
            echo "Use atcoder or codeforces."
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

    found_task="false"

    while IFS= read -r line || [[ -n "$line" ]]; do
        task="${line#"${line%%[![:space:]]*}"}"
        task="${task%"${task##*[![:space:]]}"}"

        if [[ -z "$task" || "$task" == \#* ]]; then
            continue
        fi

        found_task="true"
        create_task "$task"
    done <"$manifest_path"

    if [[ "$found_task" != "true" ]]; then
        echo "No tasks found in manifest: $manifest_path"
        exit 1
    fi
else
    if [[ $# -lt 3 ]]; then
        usage
        exit 1
    fi

    platform="$(lower "$2")"
    contest_id="$(lower "$3")"
    tasks="${4:-a b c d}"
    validate_platform "$platform"

    for task in $tasks; do
        create_task "$task"
    done
fi

print_run_commands
