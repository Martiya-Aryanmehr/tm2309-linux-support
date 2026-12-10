# Upstream Submission and Review History

## Current status — 2026-12-10

- Patch: v2, one patch in the series
- Subject: `platform/x86: bitland-mifs-wmi: add profile support for Xiaomi TM2309`
- Maintainer: Ilpo Järvinen
- **Maintainer application confirmed:** 2026-12-01
- Applied-to branch: maintainer's local `review-ilpo-next`
- Commit: `82fcec964621184cb84f5bd5eb91793fd47ad1c4`
- Public branch visibility: not confirmed by the available status check
- Mainline inclusion: not confirmed

The maintainer explicitly wrote that the patch had been applied to his local `review-ilpo-next` branch and would appear in the public `platform-drivers-x86/review-ilpo-next` branch after he pushed that local branch. Therefore, this repository describes the patch as **accepted/applied by the maintainer to a local review branch**, not as already merged into mainline Linux.

### Primary review record

- [v2 mailing-list thread and maintainer's application message](https://lore-kernel.gnuweeb.org/platform-driver-x86/20261125223322.3720-1-martiya.ar%40gmail.com/T/)
- [v2 patch message](https://lore.kernel.org/platform-driver-x86/20261125223322.3720-1-martiya.ar@gmail.com/)
- Applied commit: `82fcec964621184cb84f5bd5eb91793fd47ad1c4`

## Submission history

### v1

- Sent: 2026-11-22
- Subject: `[PATCH 1/1] platform/x86: bitland-mifs-wmi: add profile support for Xiaomi TM2309`
- [v1 mailing-list thread](https://lore-kernel.gnuweeb.org/platform-driver-x86/20261122163658.23920-1-Martiya.ar%40gmail.com/T/)

### Maintainer review

On 2026-11-23, Ilpo Järvinen requested that the TM2309 profile definitions and DMI entry be placed in alphanumerically increasing order within their respective structures.

### v2

- Sent: 2026-11-25 (mailing-list archive date: 2026-11-25 22:33 UTC)
- Subject: `[PATCH v2 1/1] platform/x86: bitland-mifs-wmi: add profile support for Xiaomi TM2309`
- Changes from v1:
  - Moved the TM2309 profile definitions before TM2424.
  - Moved the TM2309 DMI entry before TM2424.
- Maintainer application notice: 2026-12-01

The exact submitted v2 patch is archived at:
`patches/0001-platform-x86-bitland-mifs-wmi-add-profile-support-for-xiaomi-tm2309.patch`

## Status terminology

This repository uses the following distinctions:

- **Submitted:** sent to the kernel mailing list.
- **Reviewed:** maintainer feedback was received.
- **Applied to a local review branch:** maintainer confirmed the commit was applied locally.
- **Published in a maintainer branch:** the commit is visible in the public maintainer repository/branch.
- **Mainline:** the commit is present in the upstream Linux tree.

Only the first three states are established by the linked v2 thread as of this update. The public branch and mainline states must be checked independently before being updated here.

## Review and contribution practice

- Do not describe the patch as mainline-merged without a verifiable upstream commit.
- Preserve review comments and the corresponding response.
- Keep the submitted patch separate from local development changes.
- Record future revisions as new patch versions rather than silently changing an archived submission.


---

## Separate submission: TM2309 battery charge-limit support

### v2 two-patch series — submitted 2026-12-10

This is a new and separate contribution from the already-applied platform-profile patch.

- Cover letter: `[PATCH v2 0/2] platform/x86: bitland-mifs-wmi: add TM2309 charge-limit support`
- Patch 1/2: `add feature flags for attributes`
- Patch 2/2: `add TM2309 charge limit support`
- Base commit: `651456dcd86b1c066076ab895490e8557e2dcf9e`
- Author: Martiya Aryan Mehr
- Sent to: `platform-driver-x86@vger.kernel.org`
- Cc: Hans de Goede, Ilpo Järvinen, and the listed reviewers

The series was sent on 2026-12-10. Gmail recorded the three outgoing messages at
14:55:46–14:55:48 UTC, and the SMTP submission returned accepted message IDs:

- `<20261210145548.28536-1-Martiya.ar@gmail.com>`
- `<20261210145548.28536-2-Martiya.ar@gmail.com>`
- `<20261210145548.28536-3-Martiya.ar@gmail.com>`

**Current status: submitted; maintainer review/acceptance not yet confirmed.**
SMTP acceptance only confirms that the mail server accepted the messages for
delivery. It does not establish that the mailing list archived them, that a
maintainer reviewed them, or that they were applied.

### What the series changes

1. Adds a per-model `supported_features` bitmask to the driver quirks and uses
   it to control optional sysfs attributes and keyboard LED handling. TM2309
   disables unsupported keyboard mode and keyboard LED features.
2. Adds the TM2309 battery charge-limit interface using the firmware WMI
   battery function. It exposes `Standard` and `Long Life` through
   `POWER_SUPPLY_PROP_CHARGE_TYPES` on BAT0; Long Life enables the firmware's
   fixed 80% charge limit.

### Exact sent-message archive

The full cover letter and both v2 patch messages are preserved under
[`patches/charge-limit-v2/`](patches/charge-limit-v2/README.md). The `series`
file records application order.

Do not combine this series with the earlier platform-profile patch when
reporting upstream status. Each series has its own review and integration path.
