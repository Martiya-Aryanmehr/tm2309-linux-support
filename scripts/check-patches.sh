#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

KERNEL_CDN="https://cdn.jsdelivr.net/gh/torvalds/linux@"
PDX86_RAW="https://kernel.googlesource.com/pub/scm/linux/kernel/git/pdx86/platform-drivers-x86/+/"

prepare_tree() {
    local name="$1"
    local commit="$2"
    shift 2
    local tree="$TMP/$name"

    mkdir -p "$tree"
    git -C "$tree" init --quiet

    for path in "$@"; do
        mkdir -p "$tree/$(dirname "$path")"
        echo "Fetching $path at $commit" >&2
        curl --fail --silent --show-error --location \
            "$KERNEL_CDN$commit/$path" \
            --output "$tree/$path" || return 1
        git -C "$tree" add "$path" || return 1
    done

    printf '%s\n' "$tree"
}

prepare_pdx86_tree() {
    local name="$1"
    local commit="$2"
    shift 2
    local tree="$TMP/$name"

    mkdir -p "$tree"
    git -C "$tree" init --quiet

    for path in "$@"; do
        mkdir -p "$tree/$(dirname "$path")"
        echo "Fetching $path from platform-drivers-x86 at $commit" >&2
        curl --fail --silent --show-error --location \
            "$PDX86_RAW$commit/$path?format=TEXT" | base64 --decode > "$tree/$path" || return 1
        git -C "$tree" add "$path" || return 1
    done

    printf '%s\n' "$tree"
}

check_patch() {
    local tree="$1"
    local patch="$2"
    echo "Checking: ${patch#"$ROOT"/}"
    git -C "$tree" apply --check --whitespace=error "$patch"
    git -C "$tree" apply --whitespace=error "$patch"
}

echo "== Platform-profile patch =="
PROFILE_TREE="$(prepare_tree profile 2268d837dea13a78639fa3dad60472bb67478709 \
    drivers/platform/x86/bitland-mifs-wmi.c)"
check_patch "$PROFILE_TREE" \
    "$ROOT/patches/0001-platform-x86-bitland-mifs-wmi-add-profile-support-for-xiaomi-tm2309.patch"

echo
echo "== Battery charge-limit v2 series =="
BATTERY_TREE="$(prepare_pdx86_tree battery 651456dcd86b1c066076ab895490e8557e2dcf9e \
    drivers/platform/x86/bitland-mifs-wmi.c \
    drivers/platform/x86/Kconfig)"

while IFS= read -r patch_name; do
    if [[ -z "$patch_name" ]]; then
        continue
    fi
    case "$patch_name" in
        \#*) continue ;;
    esac
    patch_path="$ROOT/patches/charge-limit-v2/$patch_name"
    [[ -f "$patch_path" ]] || {
        echo "Missing patch listed in series: $patch_name" >&2
        exit 1
    }
    check_patch "$BATTERY_TREE" "$patch_path"
done < "$ROOT/patches/charge-limit-v2/series"

echo
echo "All archived patch series apply cleanly to their recorded base files."
