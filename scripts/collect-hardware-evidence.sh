#!/usr/bin/env bash
set -euo pipefail

LABEL="${1:-snapshot}"
SAFE_LABEL="$(printf '%s' "$LABEL" | tr -cs '[:alnum:]_.-' '_')"
STAMP="$(date +%Y%m%d-%H%M%S)"
OUT="${2:-$PWD/tm2309-evidence-$SAFE_LABEL-$STAMP.txt}"

{
    echo "TM2309 Linux hardware evidence"
    echo "=============================="
    echo "Label: $LABEL"
    echo "Captured: $(date --iso-8601=seconds)"
    echo

    echo "[Kernel]"
    uname -a
    echo

    echo "[Operating system]"
    if [[ -r /etc/os-release ]]; then
        . /etc/os-release
        printf 'NAME=%s\nVERSION=%s\n' "${NAME:-unknown}" "${VERSION:-unknown}"
    fi
    echo

    echo "[DMI - non-unique identifiers only]"
    for field in sys_vendor product_name product_family board_vendor board_name bios_version bios_date; do
        file="/sys/class/dmi/id/$field"
        if [[ -r "$file" ]]; then
            printf '%s: ' "$field"
            tr -d '\0' < "$file"
            echo
        fi
    done
    echo

    echo "[Platform profile]"
    for file in /sys/firmware/acpi/platform_profile_choices /sys/firmware/acpi/platform_profile; do
        if [[ -r "$file" ]]; then
            printf '%s: ' "${file##*/}"
            cat "$file"
        else
            printf '%s: unavailable\n' "${file##*/}"
        fi
    done
    echo

    echo "[Battery charge types]"
    found_battery=0
    for battery in /sys/class/power_supply/BAT*; do
        [[ -d "$battery" ]] || continue
        found_battery=1
        echo "Device: ${battery##*/}"
        for attr in type status capacity charge_types charge_type charge_control_end_threshold; do
            file="$battery/$attr"
            if [[ -r "$file" ]]; then
                printf '  %s: ' "$attr"
                cat "$file"
            fi
        done
    done
    if [[ "$found_battery" -eq 0 ]]; then
        echo "No BAT* power-supply device found."
    fi
    echo

    echo "[Driver/module]"
    if command -v lsmod >/dev/null 2>&1; then
        lsmod | grep -E '^(bitland_mifs_wmi|wmi)' || true
    fi
    if command -v modinfo >/dev/null 2>&1; then
        modinfo bitland-mifs-wmi 2>&1 | grep -E '^(filename|version|srcversion|vermagic):' || true
    fi
    echo

    echo "[Relevant kernel configuration]"
    if [[ -r /proc/config.gz ]] && command -v zgrep >/dev/null 2>&1; then
        zgrep -E '^CONFIG_(ACPI_BATTERY|ACPI_WMI|POWER_SUPPLY|PLATFORM_PROFILE)=' /proc/config.gz || true
    elif [[ -r "/boot/config-$(uname -r)" ]]; then
        grep -E '^CONFIG_(ACPI_BATTERY|ACPI_WMI|POWER_SUPPLY|PLATFORM_PROFILE)=' "/boot/config-$(uname -r)" || true
    else
        echo "Kernel config file unavailable."
    fi
    echo
    echo "End of report."
} > "$OUT"

chmod 600 "$OUT"
printf 'Evidence report saved to: %s\n' "$OUT"
printf 'Review it before sharing; the script intentionally omits serial numbers and UUIDs.\n'
