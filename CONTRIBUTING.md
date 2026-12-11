# Contributing

Thanks for taking an interest in Linux platform-profile support for the Xiaomi
Redmi Book Pro 16 2024 (TM2309).

## Scope

This repository is dedicated to the TM2309 platform-profile contribution:
hardware investigation, reproducible test notes, source provenance, and its
upstream review history. The separate battery charge-limit contribution lives
in [tm2309-battery-charge-limit](https://github.com/Martiya-Aryanmehr/tm2309-battery-charge-limit).

## Before opening a change

- Read [README.md](README.md), [HARDWARE.md](HARDWARE.md), [TESTING.md](TESTING.md),
  and [UPSTREAM.md](UPSTREAM.md).
- Preserve exact copies of submitted profile patch messages; do not silently
  edit an archived submission.
- Update status documentation whenever the patch is reviewed, applied,
  published, or merged.

## Patch and source changes

- Base kernel patches on the exact commit stated in the patch documentation.
- Keep patches small and logically independent.
- Follow Linux kernel coding style and commit-message conventions.
- Do not claim upstream acceptance, public-branch publication, or mainline
  inclusion without a verifiable record.
- Keep local compatibility modifications separate from submitted patches.

## Testing expectations

For hardware reports, include the exact model, kernel version, driver revision,
commands, relevant unedited output, power state, and known limitations.

Do not infer fan RPM, temperatures, or thermal performance from CPU load or
subjective fan noise. Label unverified behavior clearly. Never fabricate logs,
screenshots, or measurements.

## Automated checks

Run the patch applicability check before submitting a change:

```bash
bash scripts/check-patches.sh
```

The GitHub Actions workflow runs the same profile-patch check.

## Documentation

- Update [CHANGELOG.md](CHANGELOG.md) for meaningful repository changes.
- Keep [TESTING.md](TESTING.md) limited to tests actually performed.
- Keep [SOURCE.md](SOURCE.md) and `driver/README.md` consistent with the exact
  source snapshot and its provenance.
- Prefer primary kernel mailing-list messages and upstream commits.
