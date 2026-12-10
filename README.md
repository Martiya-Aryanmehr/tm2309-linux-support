# Xiaomi Redmi Book Pro 16 2024 (TM2309) — Linux Support

Linux platform-profile support for the Xiaomi Redmi Book Pro 16 2024, identified by DMI as `XIAOMI / TM2309`.

This repository documents the hardware investigation, implementation, testing, and upstream contribution for TM2309 support in the existing Linux kernel `bitland-mifs-wmi` driver.

## Project status

<details>
<summary>Upstream status (updated 2026-12-10)</summary>

**Accepted by maintainer:** Ilpo Järvinen confirmed on 2026-12-01 that the v2 patch was applied to his local `review-ilpo-next` branch.

**Commit:** `82fcec964621184cb84f5bd5eb91793fd47ad1c4`

**Public branch / mainline:** At the time of the maintainer's message, the commit was not yet visible in the public `platform-drivers-x86/review-ilpo-next` branch. This repository does not claim that the change has reached mainline Linux.

See [UPSTREAM.md](UPSTREAM.md) for the exact maintainer message and links.

</details>

| Item | Value |
|---|---|
| Laptop | Xiaomi Redmi Book Pro 16 2024 |
| Board | TM2309 |
| DMI vendor | `XIAOMI` |
| CPU | Intel Core Ultra 7 155H |
| OS used for documented testing | Arch Linux |
| Historical test kernel | `7.3.5-arch1-1` |

## Supported platform profiles

The TM2309 firmware uses the following QFAN values:

| Linux platform profile | Firmware QFAN value |
|---|---:|
| Low Power | 2 |
| Balanced | 1 |
| Performance | 3 |
| Max Power | 4 |

The firmware may report QFAN value `0` as a stale Balanced state after resume. The driver maps it to Balanced for readback but marks it non-settable, so selecting Balanced writes QFAN `1`.

A battery-specific Performance entry keeps Performance selectable while running on battery. The AC-type check is skipped because the required WMI functionality is not implemented by this model's firmware.

## Implementation

The change is a TM2309-specific quirk in the existing upstream `bitland-mifs-wmi` driver; it is not a separate driver or a userspace daemon.

The DMI match uses:

- System vendor: `XIAOMI`
- Board name: `TM2309`

The accepted upstream change adds the profile entries and DMI quirk. It does not add fan RPM or temperature monitoring.

## Using the feature

Once running a kernel that contains the change, inspect and select profiles through the standard Linux platform-profile interface. See [USAGE.md](USAGE.md).

## Testing

Testing was performed on the author's actual TM2309 device using a local development build. The report distinguishes local development testing from validation of the exact submitted patch.

Important limitations:
- The tested hwmon interface returned `EOPNOTSUPP` for fan RPM and temperature readings.
- CPU-load observations do not independently prove physical fan response.
- The exact standalone v2 patch was not independently loaded as a module or subjected to full modpost/runtime testing.

See [TESTING.md](TESTING.md) for the full test scope and limitations.

## Source and patch

- [Submitted v2 patch](patches/0001-platform-x86-bitland-mifs-wmi-add-profile-support-for-xiaomi-tm2309.patch)
- [Upstream source/commit reference](SOURCE.md)

The repository keeps the submitted patch as an archival artifact and also includes a provenance-documented source snapshot under [driver/](driver/). That snapshot was reconstructed from the stated Linux base commit plus the exact submitted profile patch; it is not a replacement for the canonical driver in the Linux kernel tree. See [SOURCE.md](SOURCE.md) and [driver/README.md](driver/README.md) for provenance.

## Hardware notes

See [HARDWARE.md](HARDWARE.md) for the known device identifiers, firmware observations, and investigation notes.

## Project history

See [CHANGELOG.md](CHANGELOG.md) for repository changes and [UPSTREAM.md](UPSTREAM.md) for the mailing-list review history.

## Author

**Martiya Aryan Mehr**

- GitHub: [@Martiya-Aryanmehr](https://github.com/Martiya-Aryanmehr)
- Telegram: [@martiya_a](https://t.me/martiya_a)

---

This repository documents hardware-specific Linux support development and upstream contribution work. Testing results are from the author's own TM2309 device.


## Additional submission: battery charge-limit support

A separate v2 two-patch series for TM2309 battery charge-limit control was sent
to the `platform-driver-x86` mailing list on 2026-12-10. It is **submitted
for review**, not yet accepted.

The series adds model-specific feature flags and exposes the firmware's fixed
80% charge limit as the Standard / Long Life charge type on BAT0.

- [Series archive and exact patch messages](patches/charge-limit-v2/)
- [Cover letter](patches/charge-limit-v2/0000-cover-letter.patch)
- [Patch 1/2 — feature flags](patches/charge-limit-v2/0001-platform-x86-bitland-mifs-wmi-add-feature-flags-for-attributes.patch)
- [Patch 2/2 — battery charge limit](patches/charge-limit-v2/0002-platform-x86-bitland-mifs-wmi-add-tm2309-charge-limit-support.patch)

This battery series is separate from the earlier platform-profile patch that
the maintainer confirmed applying to his local review branch. SMTP acceptance
of the new messages is not a review or merge confirmation.
