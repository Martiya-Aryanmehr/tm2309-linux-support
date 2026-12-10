#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

KERNEL_URL="https://github.com/torvalds/linux.git"

check_patch() {
    local tree="$1"
    local patch="$2"
    echo "Checking: ${patch#"$ROOT"/}"
    git -C "$tree" apply --check --whitespace=error "$patch"
    git -C "$tree" apply --whitespace=error "$patch"
}

checkout_base() {
    local name="$1"
    local commit="$2"
    local tree="$TMP/$name"

    mkdir -p "$tree"
    git -C "$tree" init --quiet
    git -C "$tree" remote add origin "$KERNEL_URL"
    git -C "$tree" fetch --quiet --filter=blob:none --depth=1 origin "$commit"
    git -C "$tree" checkout --quiet --detach FETCH_HEAD
    printf '%s\n' "$tree"
}

echo "== Platform-profile patch =="
PROFILE_TREE="$(checkout_base profile 2268d837dea13a78639fa3dad60472bb67478709)"
check_patch "$PROFILE_TREE" "$ROOT/patches/0001-platform-x86-bitland-mifs-wmi-add-profile-support-for-xiaomi-tm2309.patch"

echo
echo "== Battery charge-limit v2 series =="
BATTERY_TREE="$(checkout_base battery 651456dcd86b1c066076ab895490e8557e2dcf9e)"
while IFS= read -r patch_name; do
    [[ -z "$patch_name" || "$patch_name" == #* ]] && continue
    patch_path="$ROOT/patches/charge-limit-v2/$patch_name"
    [[ -f "$patch_path" ]] || {
        echo "Missing patch listed in series: $patch_name" >&2
        exit 1
    }
    check_patch "$BATTERY_TREE" "$patch_path"
done < "$ROOT/patches/charge-limit-v2/series"

echo
echo "All archived patch series apply cleanly to their recorded base commits."
