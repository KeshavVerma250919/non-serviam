#!/usr/bin/env bash
# Catches the mistakes that break Unity repos: missing or orphaned .meta files,
# duplicate GUIDs, generated folders in git, and binaries that skipped LFS.
# Runs in CI. Run it locally from Git Bash: bash tools/check-repo.sh
set -uo pipefail
cd "$(git rev-parse --show-toplevel)"
fail=0
report() { echo "FAIL: $1"; fail=1; }

declare -A tracked=() folders=() guids=()
while IFS= read -r -d '' path; do
    tracked["$path"]=1
    folder=$(dirname "$path")
    while [[ $folder == Assets/* && -z ${folders["$folder"]:-} ]]; do
        folders["$folder"]=1
        folder=$(dirname "$folder")
    done
done < <(git ls-files -z)

for path in "${!tracked[@]}"; do
    case "$path" in
        Library/*|Temp/*|Obj/*|Logs/*|UserSettings/*|Build/*|Builds/*) report "generated file in git: $path" ;;
    esac
    [[ $path == Assets/* ]] || continue
    name=$(basename "$path")
    [[ $name == .* ]] && continue
    if [[ $path == *.meta ]]; then
        asset=${path%.meta}
        [[ -n ${tracked["$asset"]:-} || -n ${folders["$asset"]:-} ]] || report "meta file without its asset: $path"
        guid=$(sed -n 's/^guid: *\([0-9a-f]\{32\}\).*/\1/p' "$path")
        if [[ -z $guid ]]; then report "meta file without a valid guid: $path"
        elif [[ -n ${guids["$guid"]:-} ]]; then report "duplicate guid: $path and ${guids["$guid"]}"
        else guids["$guid"]=$path; fi
    else
        [[ -n ${tracked["$path.meta"]:-} ]] || report "missing meta file: $path"
    fi
done
for folder in "${!folders[@]}"; do
    [[ -n ${tracked["$folder.meta"]:-} ]] || report "missing meta file for folder: $folder"
done

while IFS= read -r path; do
    [[ -z $path ]] && continue
    git cat-file -p ":$path" | head -c 40 | grep -q '^version https://git-lfs' || report "should be in Git LFS: $path"
done < <(git ls-files ':(attr:filter=lfs)')

[[ $fail -eq 0 ]] && echo "OK: ${#tracked[@]} files checked"
exit $fail
