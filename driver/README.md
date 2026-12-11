# Driver Source Snapshot

This directory contains the complete `bitland-mifs-wmi.c` source file with the TM2309 platform-profile change applied.

## Provenance

- Base Linux kernel commit: `2268d837dea13a78639fa3dad60472bb67478709`
- Base file: [drivers/platform/x86/bitland-mifs-wmi.c at the base commit](https://github.com/torvalds/linux/blob/2268d837dea13a78639fa3dad60472bb67478709/drivers/platform/x86/bitland-mifs-wmi.c)
- Applied change: Martiya Aryan Mehr's v2 patch, sent 2026-11-25
- Accepted maintainer commit: `82fcec964621184cb84f5bd5eb91793fd47ad1c4`
- Maintainer confirmation: [mailing-list thread](https://lore-kernel.gnuweeb.org/platform-driver-x86/20261125223322.3720-1-martiya.ar%40gmail.com/T/)

The file was reconstructed by taking the base-commit source and applying the exact additions shown in the submitted v2 patch. The additions are the TM2309 profile table and the matching DMI entry. This is a source snapshot of that accepted change, not a claim that the commit is already present in Linus' mainline tree.

The source snapshot is kept separate from later local development work. The independent battery charge-limit series has its own repository: [tm2309-battery-charge-limit](https://github.com/Martiya-Aryanmehr/tm2309-battery-charge-limit).
