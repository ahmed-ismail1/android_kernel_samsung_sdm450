# Samsung Galaxy A11 / A02s Linux 4.19 Port

This branch contains a Linux 4.19 MSM8953/SDM450 baseline for the Samsung
Galaxy A11 (`a11q`) and Galaxy A02s (`a02q`) porting project.

## Current status

The old A11 configuration is merged over the 4.19 MSM8953 baseline and resolved
through 4.19 Kconfig into `vendor/a11q_sdm450_4.19_baseline_defconfig`. This
carries forward Android-facing options while retaining required 4.19 base
settings. `ARCH_ZQL1871`, the HS70 DTS includes, and ten Samsung SDM450 overlay
targets are integrated. GitHub Actions builds an experimental AnyKernel3 ZIP
using the runner's latest Ubuntu Clang package; neither the package nor M11
compatibility has been verified on hardware.

Primary target: Samsung Galaxy A11 / SM-A115F (`a11q`).

## Verified baseline

- Linux 4.19.325
- Snapdragon 450 / MSM8953 platform support
- A11-derived `vendor/a11q_sdm450_4.19_baseline_defconfig`
- A11-derived defconfig resolves through 4.19 Kconfig
- Samsung HS70 base DTBs and ten revision overlays compile
- AnyKernel3 build workflow: `.github/workflows/samsung-m11-a11-kernel.yml`
- Runtime boot, device compatibility, and stability are not verified

Do not treat the CI ZIP as a stable or hardware-verified release.

## Porting order

1. Validate the A11-derived kernel and AnyKernel3 package on the SM-A115F.
2. Port A11-specific display, touch, modem, charging, storage, camera, Wi-Fi,
   USB, sensors, and security integrations to the 4.19 driver APIs.
3. Verify the kernel boot image layout and Android-facing interfaces.
4. Test recovery, boot, stability, and thermal behavior on the SM-A115F.
