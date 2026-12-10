# Hardware and Firmware Notes

## Identified device

| Property | Observed value |
|---|---|
| Product | Xiaomi Redmi Book Pro 16 2024 |
| Board name | TM2309 |
| DMI system vendor | XIAOMI |
| CPU | Intel Core Ultra 7 155H (Meteor Lake) |
| BIOS version | RMAMT6B0P0B0B |
| BIOS date | 2025-06-10 (as reported by the system) |

These identifiers describe the author's tested device. Other configurations sold under similar product names should be checked by DMI before assuming compatibility.

## Firmware interface

The platform-profile implementation uses the existing Bitland MIFS WMI driver and the firmware's QFAN profile values.

| Profile | QFAN |
|---|---:|
| Low Power | 2 |
| Balanced | 1 |
| Performance | 3 |
| Max Power | 4 |

### Special cases

- Firmware may return QFAN `0` as a stale Balanced state after resume.
- The driver maps QFAN `0` to Balanced for readback but marks that entry non-settable.
- Setting Balanced therefore uses QFAN `1`.
- A battery-specific Performance entry is included.
- The AC-type WMI check is skipped because the required function is not implemented by this model's firmware.

## Monitoring limitations

During the documented tests, fan RPM and temperature reads through the driver's hwmon interface returned `EOPNOTSUPP`. As a result, those values could not be used to independently verify fan response or thermal performance.

## Reproducing the hardware identification

On a Linux installation, inspect the DMI values with:

```bash
sudo dmidecode -s system-manufacturer
sudo dmidecode -s baseboard-product-name
sudo dmidecode -s bios-version
sudo dmidecode -s bios-release-date
```

The kernel quirk matches the system vendor `XIAOMI` and board name `TM2309`.
