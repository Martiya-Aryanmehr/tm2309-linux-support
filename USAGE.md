# Using TM2309 Platform Profiles

This guide applies to kernels whose `bitland-mifs-wmi` driver includes the TM2309 profile quirk.

## 1. Check whether the driver exposes the profiles

Run:

```bash
cat /sys/firmware/acpi/platform_profile_choices
cat /sys/firmware/acpi/platform_profile
```

The expected choices are:

```text
low-power balanced performance max-power
```

The second command prints the currently selected profile.

If `/sys/firmware/acpi/platform_profile` does not exist, the running kernel may not include the driver support, the driver may not have bound to the device, or the platform-profile interface may not have been registered.

## 2. Select a profile

The standard Linux interface accepts one profile name at a time. For example:

```bash
echo performance | sudo tee /sys/firmware/acpi/platform_profile
```

Other accepted values:

```text
low-power
balanced
performance
max-power
```

Read the current value again to check the driver's reported selection:

```bash
cat /sys/firmware/acpi/platform_profile
```

## 3. AC power and battery

The TM2309 quirk includes a battery-specific Performance entry. The submitted implementation is intended to keep Performance selectable on battery as well as on AC power.

The platform-profile interface reports the selected policy; it is not a direct measurement of fan speed, temperature, or power consumption.

## 4. Troubleshooting

Collect these details when reporting a problem:

```bash
uname -r
cat /sys/firmware/acpi/platform_profile_choices
cat /sys/firmware/acpi/platform_profile
sudo journalctl -k -b | grep -iE 'bitland|wmi|platform.profile'
sudo dmidecode -s system-manufacturer
sudo dmidecode -s baseboard-product-name
```

Also include whether the laptop is connected to AC power or running on battery, and which profile you attempted to select.

Do not assume that a successful sysfs write proves a specific fan RPM or thermal result. The tested hwmon interface did not provide usable fan RPM/temperature readings on this device.

## 5. Availability

These instructions do not install or backport the driver. They assume that the running kernel already contains the TM2309 change. See [UPSTREAM.md](UPSTREAM.md) for the verified review status.
