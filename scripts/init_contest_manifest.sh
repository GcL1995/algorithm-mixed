#!/usr/bin/env bash
set -euo pipefail

usage() {
    echo "Usage: $0 <platform> <contest_id> [tasks]"
    echo "Example: $0 atcoder abc300 'a b c d'"
    echo "Example: $0 codeforces 2000 'a b c d e'"
}

lower() {
    printf '%s' "$1" | tr '[:upper:]' '[:lower:]'
}

if [[ $# -lt 2 ]]; then
    usage
    exit 1
fi

platform="$(lower "$1")"
contest_id="$(lower "$2")"
tasks="${3:-a b c d}"

case "$platform" in
    atcoder|codeforces) ;;
    *)
        echo "Unsupported platform: $platform"
        echo "Use atcoder or codeforces."
        exit 1
        ;;
esac

root_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
target_dir="${root_dir}/contests/${platform}"
template="${root_dir}/templates/contest_manifest.txt.tpl"
target_path="${target_dir}/${contest_id}.txt"

if [[ ! -f "$template" ]]; then
    echo "Missing template: $template"
    exit 1
fi

if [[ -e "$target_path" ]]; then
    echo "File already exists: $target_path"
    exit 1
fi

mkdir -p "$target_dir"

sed \
    -e "s|__PLATFORM__|${platform}|g" \
    -e "s|__CONTEST__|${contest_id}|g" \
    "$template" >"$target_path"

for task in $tasks; do
    printf '%s\n' "$task" >>"$target_path"
done

echo "Created ${target_path}"
