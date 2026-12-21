# Samsung Galaxy A11 / A02s Linux 4.19 Port

This branch contains a Linux 4.19 MSM8953/SDM450 baseline for the Samsung
Galaxy A11 (`a11q`) and Galaxy A02s (`a02q`) porting project.

## Current status

The generic MSM8953/SDM450 kernel image is buildable. This branch is **not**
bootable on a phone yet because verified A11Q/A02Q board DTS/DTBO data,
device-specific drivers, and a device defconfig still need to be ported.

Primary target: Samsung Galaxy A11 / SM-A115F (`a11q`).

## Verified baseline

- Linux 4.19.325
- Snapdragon 450 / MSM8953 platform support
- Generic `vendor/msm8953-perf_defconfig`
- `Image.gz` build verified with Clang 12
- GitHub Actions baseline workflow

Do not flash the generic baseline image to a phone.

## Porting order

1. Confirm the exact A11 model and stock boot metadata.
2. Add verified A11Q board DTS/DTBO data and defconfig.
3. Port A11-specific display, touch, modem, charging, storage, camera, Wi-Fi,
   USB, sensors, and security integrations.
4. Build and validate recovery, boot, stability, and thermal behavior.
