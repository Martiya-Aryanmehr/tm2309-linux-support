# Driver Source Reference

The TM2309 profile support is a small hardware-specific quirk in the Linux kernel's existing `drivers/platform/x86/bitland-mifs-wmi.c` driver.

## Accepted change

- Patch: `platform/x86: bitland-mifs-wmi: add profile support for Xiaomi TM2309`
- Maintainer-applied commit: `82fcec964621184cb84f5bd5eb91793fd47ad1c4`
- Maintainer application: 2026-12-01, to the local `review-ilpo-next` branch
- [Mailing-list review and application record](https://lore-kernel.gnuweeb.org/platform-driver-x86/20261125223322.3720-1-martiya.ar%40gmail.com/T/)

## Why the full driver file is not copied here

The accepted change modifies an existing kernel driver. Copying a complete driver file without first verifying the exact parent revision and applying the maintainer's commit would risk publishing a mismatched or misleading source snapshot.

For that reason, this repository archives the exact submitted v2 patch and records the maintainer-applied commit instead of presenting an unverified full driver file as the accepted source.

To inspect the kernel source, use the Linux kernel repository and select the revision/branch that contains commit `82fcec964621184cb84f5bd5eb91793fd47ad1c4`. The relevant source path is:

`drivers/platform/x86/bitland-mifs-wmi.c`

The local review-branch application is confirmed by the maintainer's message; public publication and mainline inclusion are separate milestones tracked in [UPSTREAM.md](UPSTREAM.md).
