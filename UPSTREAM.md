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

The maintainer explicitly wrote that the patch had been applied to his local
`review-ilpo-next` branch and would appear in the public
`platform-drivers-x86/review-ilpo-next` branch after he pushed that local
branch. Therefore, this repository describes the patch as **accepted/applied
by the maintainer to a local review branch**, not as already merged into
mainline Linux.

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

On 2026-11-23, Ilpo Järvinen requested that the TM2309 profile definitions
and DMI entry be placed in alphanumerically increasing order within their
respective structures.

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

- **Submitted:** sent to the kernel mailing list.
- **Reviewed:** maintainer feedback was received.
- **Applied to a local review branch:** maintainer confirmed the commit was applied locally.
- **Published in a maintainer branch:** the commit is visible in the public maintainer repository/branch.
- **Mainline:** the commit is present in the upstream Linux tree.

Only the first three states are established by the linked v2 thread as of
this update. Public branch and mainline status must be checked independently
before being updated here.

## Review and contribution practice

- Do not describe the patch as mainline-merged without a verifiable upstream commit.
- Preserve review comments and the corresponding response.
- Keep the submitted patch separate from local development changes.
- Record future revisions as new patch versions rather than silently changing an archived submission.

## Related contribution

The separate battery charge-limit series has its own repository and upstream
status: [tm2309-battery-charge-limit](https://github.com/Martiya-Aryanmehr/tm2309-battery-charge-limit).
Its submission does not alter the status of this platform-profile patch.
