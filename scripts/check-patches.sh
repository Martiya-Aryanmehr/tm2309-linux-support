#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

BASE_COMMIT="2268d837dea13a78639fa3dad60472bb67478709"
KERNEL_CDN="https://cdn.jsdelivr.net/gh/torvalds/linux@"
TREE="$TMP/profile"
SOURCE="drivers/platform/x86/bitland-mifs-wmi.c"

mkdir -p "$TREE/$(dirname "$SOURCE")"
echo "Fetching $SOURCE from torvalds/linux at $BASE_COMMIT"
curl --fail --silent --show-error --location \
    "$KERNEL_CDN$BASE_COMMIT/$SOURCE" --output "$TREE/$SOURCE"

PATCH="$ROOT/patches/0001-platform-x86-bitland-mifs-wmi-add-profile-support-for-xiaomi-tm2309.patch"
git -C "$TREE" init --quiet
git -C "$TREE" add "$SOURCE"

echo "Checking platform-profile patch"
git -C "$TREE" apply --check --whitespace=error "$PATCH"
git -C "$TREE" apply --whitespace=error "$PATCH"

echo "Platform-profile patch applies cleanly to its recorded base."
