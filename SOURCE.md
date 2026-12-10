# Driver Source Reference

The TM2309 platform-profile support is a hardware-specific quirk in the Linux kernel's existing `drivers/platform/x86/bitland-mifs-wmi.c` driver.

## Source snapshot in this repository

This repository includes [`driver/bitland-mifs-wmi.c`](driver/bitland-mifs-wmi.c), a complete source snapshot reconstructed by taking the upstream driver at base commit `2268d837dea13a78639fa3dad60472bb67478709` and applying the exact submitted TM2309 v2 profile patch.

- Base source: [Linux driver at the base commit](https://github.com/torvalds/linux/blob/2268d837dea13a78639fa3dad60472bb67478709/drivers/platform/x86/bitland-mifs-wmi.c)
- Snapshot provenance: [driver/README.md](driver/README.md)
- Submitted patch: [profile patch v2](patches/0001-platform-x86-bitland-mifs-wmi-add-profile-support-for-xiaomi-tm2309.patch)

The snapshot is provided for review and reproducibility. It is not claimed to be the current Linux driver, nor does its presence imply that the patch is already in Linus' mainline tree.

## Accepted change

- Patch: `platform/x86: bitland-mifs-wmi: add profile support for Xiaomi TM2309`
- Maintainer-applied commit: `82fcec964621184cb84f5bd5eb91793fd47ad1c4`
- Maintainer application: 2026-12-01, to the local `review-ilpo-next` branch
- [Mailing-list review and application record](https://lore-kernel.gnuweeb.org/platform-driver-x86/20261125223322.3720-1-martiya.ar%40gmail.com/T/)

## Canonical upstream source

The canonical driver remains in the Linux kernel repository at:

`drivers/platform/x86/bitland-mifs-wmi.c`

Use a kernel revision that contains the maintainer-applied commit above when checking the accepted upstream result. Public maintainer-branch publication and mainline inclusion are separate milestones tracked in [UPSTREAM.md](UPSTREAM.md).
