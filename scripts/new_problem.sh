#!/usr/bin/env bash
set -euo pipefail

usage() {
    echo "Usage: $0 <lang> <platform> <id> <name> [target_subdir]"
    echo "Example: $0 python leetcode 1 two_sum"
    echo "Example: $0 python leetcode 3190 sample_problem contest/weekly_496"
}

lower() {
    printf '%s' "$1" | tr '[:upper:]' '[:lower:]'
}

validate_target_subdir() {
    local subdir="$1"

    if [[ -z "$subdir" ]]; then
        return
    fi

    if [[ "$subdir" = /* || "$subdir" == *".."* ]]; then
        echo "Invalid target subdir: $subdir"
        exit 1
    fi
}

upper() {
    printf '%s' "$1" | tr '[:lower:]' '[:upper:]'
}

to_pascal_case() {
    awk -F'_' '{
        for (i = 1; i <= NF; i++) {
            printf "%s", toupper(substr($i, 1, 1)) substr($i, 2)
        }
        printf "\n"
    }' <<<"$1"
}

to_title_case() {
    awk -F'_' '{
        for (i = 1; i <= NF; i++) {
            printf "%s%s", toupper(substr($i, 1, 1)) substr($i, 2), (i < NF ? " " : "")
        }
        printf "\n"
    }' <<<"$1"
}

pad_leetcode_id() {
    if [[ "$1" =~ ^[0-9]+$ ]]; then
        printf "%04d" "$1"
    else
        printf '%s' "$1"
    fi
}

escape_sed() {
    printf '%s' "$1" | sed -e 's/[&|]/\\&/g'
}

to_relative_path() {
    local path="$1"

    if [[ "$path" == "$root_dir/"* ]]; then
        printf '%s' "${path#$root_dir/}"
    else
        printf '%s' "$path"
    fi
}

if [[ $# -lt 4 ]]; then
    usage
    exit 1
fi

lang="$(lower "$1")"
platform="$(lower "$2")"
problem_id="$(lower "$3")"
name="$(lower "${4//-/_}")"
target_subdir="$(lower "${5:-}")"

root_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
validate_target_subdir "$target_subdir"

case "$lang" in
    python) ext="py" ;;
    java) ext="java" ;;
    go) ext="go" ;;
    cpp) ext="cpp" ;;
    *)
        echo "Unsupported language: $lang"
        exit 1
        ;;
esac

case "$platform" in
    leetcode|atcoder|codeforces) ;;
    *)
        echo "Unsupported platform: $platform"
        exit 1
        ;;
esac

class_name=""
template_kind="contest"
sample_dir=""
sample_input=""
sample_output=""

case "$platform" in
    leetcode)
        template_kind="leetcode"
        padded_id="$(pad_leetcode_id "$problem_id")"
        title="LeetCode ${problem_id}. $(to_title_case "$name")"
        url="https://leetcode.com/problems/${name//_/-}/"
        target_dir="${root_dir}/${lang}/leetcode"

        if [[ -n "$target_subdir" ]]; then
            target_dir="${target_dir}/${target_subdir}"
        fi

        case "$lang" in
            java)
                class_name="LC${padded_id}$(to_pascal_case "$name")"
                file_name="${class_name}.java"
                ;;
            python)
                file_name="lc_${padded_id}_${name}.py"
                ;;
            go)
                file_name="lc_${padded_id}_${name}.go"
                ;;
            cpp)
                file_name="lc_${padded_id}_${name}.cpp"
                ;;
        esac
        ;;
    atcoder)
        contest_id="$problem_id"
        task_id="$name"
        title="AtCoder $(upper "$contest_id") $(upper "$task_id")"
        url="https://atcoder.jp/contests/${contest_id}/tasks/${contest_id}_${task_id}"
        target_dir="${root_dir}/${lang}/atcoder"
        sample_dir="${root_dir}/samples/atcoder/${contest_id}/${task_id}"
        sample_input="${sample_dir}/sample1.in"
        sample_output="${sample_dir}/sample1.out"

        case "$lang" in
            java)
                class_name="AC$(upper "$contest_id")$(to_pascal_case "$task_id")"
                file_name="${class_name}.java"
                ;;
            python)
                file_name="ac_${contest_id}_${task_id}.py"
                ;;
            go)
                file_name="ac_${contest_id}_${task_id}.go"
                ;;
            cpp)
                file_name="ac_${contest_id}_${task_id}.cpp"
                ;;
        esac
        ;;
    codeforces)
        round_id="$problem_id"
        task_id="$name"
        title="Codeforces ${round_id}$(upper "$task_id")"
        url="https://codeforces.com/problemset/problem/${round_id}/$(upper "$task_id")"
        target_dir="${root_dir}/${lang}/codeforces"
        sample_dir="${root_dir}/samples/codeforces/${round_id}/${task_id}"
        sample_input="${sample_dir}/sample1.in"
        sample_output="${sample_dir}/sample1.out"

        case "$lang" in
            java)
                class_name="CF${round_id}$(to_pascal_case "$task_id")"
                file_name="${class_name}.java"
                ;;
            python)
                file_name="cf_${round_id}_${task_id}.py"
                ;;
            go)
                file_name="cf_${round_id}_${task_id}.go"
                ;;
            cpp)
                file_name="cf_${round_id}_${task_id}.cpp"
                ;;
        esac
        ;;
esac

template="${root_dir}/templates/${lang}_${template_kind}.${ext}.tpl"
target_path="${target_dir}/${file_name}"

if [[ ! -f "$template" ]]; then
    echo "Missing template: $template"
    exit 1
fi

if [[ -e "$target_path" ]]; then
    echo "File already exists: $target_path"
    exit 1
fi

mkdir -p "$target_dir"

if [[ -n "$sample_dir" ]]; then
    mkdir -p "$sample_dir"

    if [[ ! -e "$sample_input" ]]; then
        : >"$sample_input"
    fi

    if [[ ! -e "$sample_output" ]]; then
        : >"$sample_output"
    fi
fi

sed \
    -e "s|__TITLE__|$(escape_sed "$title")|g" \
    -e "s|__URL__|$(escape_sed "$url")|g" \
    -e "s|__TIME__|O(?)|g" \
    -e "s|__SPACE__|O(?)|g" \
    -e "s|__CLASS_NAME__|$(escape_sed "$class_name")|g" \
    "$template" >"$target_path"

echo "Created ${target_path}"

if [[ -n "$sample_dir" ]]; then
    echo "Sample input: $(to_relative_path "$sample_input")"
    echo "Sample output: $(to_relative_path "$sample_output")"
fi
