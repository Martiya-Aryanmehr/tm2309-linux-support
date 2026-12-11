# TM2309 Platform Profile Support — Testing Report

## 1. Test environment

| Item | Value |
|---|---|
| Laptop | Xiaomi Redmi Book Pro 16 2024 |
| DMI System Vendor | XIAOMI |
| DMI Board Name | TM2309 |
| Operating System | Arch Linux |
| Tested Kernel | 7.3.5-arch1-1 |
| Driver | bitland-mifs-wmi |

Testing was performed on the actual TM2309 hardware.

## 2. Implementation under test

The development implementation adds a TM2309-specific quirk to the existing
`bitland-mifs-wmi` driver.

| Linux platform profile | QFAN value |
|---|---:|
| Low Power | 2 |
| Balanced | 1 |
| Performance | 3 |
| Max Power | 4 |

The firmware may report QFAN value `0` as a stale Balanced state after resume.
The implementation maps this value to Balanced for readback and marks it as
non-settable.

A separate Performance entry is provided for battery operation. The AC type
check is skipped because the required AC type WMI functionality is not
implemented by this platform's firmware.

## 3. Build and driver loading

The development driver was compiled as an external module against the running
Arch Linux kernel, and the custom development module was successfully loaded.

The development source included local compatibility changes required by the
installed Arch Linux kernel headers. These changes are separate from the
submitted upstream patch.

Patched and unmodified driver objects were also built against
`linux-next-20261120` without compiler warnings.

The exact standalone v2 patch was not independently loaded as a module.
Full modpost and runtime testing of that isolated patch were not performed.

## 4. Functional testing

### AC power

The following checks were performed using the development driver:

- Available platform profile choices.
- Selection and readback of Low Power.
- Selection and readback of Balanced.
- Selection and readback of Performance.
- Selection and readback of Max Power.

All four profile selection and readback paths were exercised while connected
to AC power.

### Battery power and transitions

- Performance selection and readback were tested on battery.
- AC-to-battery and battery-to-AC transitions were checked while Performance
  was selected.

### CPU load

Controlled CPU-load testing was performed using four concurrent `yes`
processes. These observations were supplementary checks only; they do not
independently establish physical fan response or thermal behavior.

## 5. Hardware-monitoring limitations

Fan RPM and temperature readings exposed through the tested hwmon interface
returned `EOPNOTSUPP`. Consequently, reliable RPM and temperature measurements
were not available, and physical fan response to individual QFAN values was
not independently verified.

## 6. Test scope and limitations

The successful module loading and functional checks apply to the local
development driver, which contained local compatibility changes for the
installed Arch Linux headers. Those changes are not part of the submitted
upstream patch.

Although patched and unmodified driver objects were compiled against
`linux-next-20261120` without compiler warnings, the exact standalone v2
patch has not undergone independent module loading, full modpost validation,
or isolated runtime testing.

The results must not be interpreted as proof that the submitted patch has
passed complete upstream integration testing.

## 7. Upstream status

The v2 profile patch was submitted on 2026-11-25. The maintainer confirmed on
2026-12-01 that it was applied to his local `review-ilpo-next` branch.
Public publication and mainline inclusion were not confirmed. See
[UPSTREAM.md](UPSTREAM.md).

## 8. Summary

Testing on the actual Xiaomi Redmi Book Pro 16 2024 (TM2309) demonstrated
platform-profile selection and readback using the local development driver.
Battery Performance selection and power-source transition checks were also
performed.

Hwmon limitations prevented reliable fan RPM and temperature measurements,
and the exact standalone upstream patch has not yet undergone independent
runtime testing.

## Reproducible hardware evidence

On the TM2309 itself, run the privacy-conscious collector from the repository
root:

```bash
bash scripts/collect-hardware-evidence.sh baseline
```

After selecting a profile, capture it with a matching label:

```bash
bash scripts/collect-hardware-evidence.sh profile-low-power
bash scripts/collect-hardware-evidence.sh profile-balanced
bash scripts/collect-hardware-evidence.sh profile-performance
bash scripts/collect-hardware-evidence.sh profile-max-power
```

Only capture states that were actually selected and observed. The collector
is read-only and intentionally excludes serial numbers, UUIDs, and full
kernel logs. Review generated reports before sharing them.
