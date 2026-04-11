#!/usr/bin/env bash
set -euo pipefail

usage() {
    echo "Usage: $0 <contest_name>"
    echo "Example: $0 weekly_451"
    echo "Example: $0 biweekly_152"
}

if [[ $# -ne 1 ]]; then
    usage
    exit 1
fi

contest_name="$1"
root_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
target_dir="${root_dir}/contests/leetcode"
template="${root_dir}/templates/leetcode_contest.txt.tpl"
target_path="${target_dir}/${contest_name}.txt"

if [[ ! -f "$template" ]]; then
    echo "Missing template: $template"
    exit 1
fi

if [[ -e "$target_path" ]]; then
    echo "File already exists: $target_path"
    exit 1
fi

mkdir -p "$target_dir"

sed -e "s|__CONTEST__|${contest_name}|g" "$template" >"$target_path"

echo "Created ${target_path}"
