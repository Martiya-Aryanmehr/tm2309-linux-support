# Xiaomi Redmi Book Pro 16 2024 (TM2309) — Platform Profile Support

This repository is dedicated to the **TM2309 platform-profile patch** for the
Xiaomi Redmi Book Pro 16 2024. It documents the hardware investigation,
implementation, testing, and upstream review history for the existing Linux
kernel `bitland-mifs-wmi` driver.

## Project status

**Maintainer application confirmed:** Ilpo Järvinen confirmed on 2026-12-01
that the v2 profile patch was applied to his local `review-ilpo-next` branch.

- Applied commit: `82fcec964621184cb84f5bd5eb91793fd47ad1c4`
- Public maintainer-branch publication: not independently confirmed here.
- Mainline inclusion: not claimed.

See [UPSTREAM.md](UPSTREAM.md) for the review record and precise status.

| Item | Value |
|---|---|
| Laptop | Xiaomi Redmi Book Pro 16 2024 |
| Board | TM2309 |
| DMI vendor | `XIAOMI` |
| CPU | Intel Core Ultra 7 155H |
| OS used for documented testing | Arch Linux |
| Historical test kernel | `7.3.5-arch1-1` |

## Supported platform profiles

| Linux platform profile | Firmware QFAN value |
|---|---:|
| Low Power | 2 |
| Balanced | 1 |
| Performance | 3 |
| Max Power | 4 |

The firmware may report QFAN value `0` as a stale Balanced state after resume.
The driver maps it to Balanced for readback but marks it non-settable, so
selecting Balanced writes QFAN `1`.

A battery-specific Performance entry keeps Performance selectable while
running on battery. The AC-type check is skipped because the required WMI
functionality is not implemented by this model's firmware.

## Implementation

The change is a TM2309-specific quirk in the existing upstream
`bitland-mifs-wmi` driver; it is not a separate driver or userspace daemon.
The DMI match uses system vendor `XIAOMI` and board name `TM2309`.

The accepted change adds profile entries and the DMI quirk. It does not add
fan RPM or temperature monitoring.

Once running a kernel that contains the change, inspect and select profiles
through the standard Linux platform-profile interface. See [USAGE.md](USAGE.md).

## Testing

Testing was performed on the author's actual TM2309 device using a local
development build. The report distinguishes local development testing from
validation of the exact submitted patch.

Known limitations:
- The tested hwmon interface returned `EOPNOTSUPP` for fan RPM and temperature.
- CPU-load observations do not independently prove physical fan response.
- The exact standalone v2 patch was not independently loaded as a module or
  subjected to full modpost/runtime testing.

See [TESTING.md](TESTING.md) for the complete scope and limitations.

## Exact mailing-list submission archive

- [Submission metadata, Message-ID and review status](docs/SUBMISSION.md)
- [Exact submitted v2 patch](patches/0001-platform-x86-bitland-mifs-wmi-add-profile-support-for-xiaomi-tm2309.patch)
- [One-patch series manifest](patches/series)

The archived patch is the original one-message `[PATCH v2 1/1]` submission;
there was no separate cover letter.
- [Source provenance and upstream reference](SOURCE.md)

The repository includes a provenance-documented source snapshot under
[driver/](driver/). It was reconstructed from the stated Linux base commit plus
the exact submitted profile patch. It is not a replacement for the canonical
driver in the Linux kernel tree.

## Hardware notes

See [HARDWARE.md](HARDWARE.md) for device identifiers, firmware observations,
and investigation notes.

## Project history

See [CHANGELOG.md](CHANGELOG.md) for repository changes and [UPSTREAM.md](UPSTREAM.md)
for the mailing-list review history.

## Author

**Martiya Aryan Mehr**

- GitHub: [@Martiya-Aryanmehr](https://github.com/Martiya-Aryanmehr)
- Telegram: [@martiya_a](https://t.me/martiya_a)

---

This repository is intentionally limited to the platform-profile contribution.
The separate TM2309 battery charge-limit v2 series is maintained in
[tm2309-battery-charge-limit](https://github.com/Martiya-Aryanmehr/tm2309-battery-charge-limit).
