# Contributing

Thanks for taking an interest in Linux support for the Xiaomi Redmi Book Pro 16 2024 (TM2309).

## Scope

This repository tracks hardware investigation, reproducible test notes, and patch submissions related to TM2309 support in the Linux kernel. The canonical driver lives in the Linux kernel tree; this repository is a support and archival project.

## Before opening a change

- Read [README.md](README.md), [HARDWARE.md](HARDWARE.md), [TESTING.md](TESTING.md), and [UPSTREAM.md](UPSTREAM.md).
- Keep platform-profile work separate from battery charge-limit work unless a maintainer explicitly requests a combined series.
- Preserve exact copies of submitted patch messages under `patches/`; do not silently edit an archived submission.
- Update the relevant status documentation whenever a patch is sent, reviewed, applied, published, or merged.

## Patch and source changes

- Base kernel patches on the exact commit stated in the patch-series documentation.
- Keep patches small and logically independent.
- Follow Linux kernel coding style and commit-message conventions.
- Include `Signed-off-by` only when the author is entitled to provide it under the Developer's Certificate of Origin.
- Do not claim upstream acceptance, public-branch publication, or mainline inclusion without a verifiable record.
- Keep local compatibility modifications separate from the patch intended for upstream submission.

## Testing expectations

For hardware reports, include:

- Exact laptop model and DMI identifiers.
- Kernel version, configuration where relevant, and driver revision.
- Exact commands and relevant unedited output.
- Whether the test used the in-tree driver, an external development module, or a locally modified source tree.
- AC/battery state and the selected profile or charge type.
- Known limitations and any result that could not be measured.

Do not infer fan RPM, temperatures, or thermal performance from CPU load or subjective fan noise. Label unverified behavior clearly. Never fabricate logs, screenshots, or measurements.

## Automated checks

Run the patch applicability check before submitting a change:

```bash
bash scripts/check-patches.sh
```

The GitHub Actions workflow runs the same check for changes to patches, source snapshots, scripts, and workflow files.

## Documentation

- Update [CHANGELOG.md](CHANGELOG.md) for meaningful repository changes.
- Keep [TESTING.md](TESTING.md) limited to tests that were actually performed.
- Keep [SOURCE.md](SOURCE.md) and `driver/README.md` consistent with the exact source snapshot and its provenance.
- Prefer links to primary kernel mailing-list messages and upstream commits.
