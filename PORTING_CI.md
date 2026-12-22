# GitHub Actions kernel build

The workflow at `.github/workflows/samsung-m11-a11-kernel.yml` builds
`vendor/a11q_sdm450_4.19_baseline_defconfig` on Ubuntu 24.04 using the latest
Clang package available from that runner's Ubuntu repositories. It also builds
the three Qualcomm base DTBs and ten Samsung HS70 DTBOs, then packages the
kernel as an experimental AnyKernel3 ZIP.

## Run it

1. Push this branch to a GitHub repository where you can run Actions.
2. Open **Actions → Samsung M11/A11 Linux 4.19 AnyKernel → Run workflow**.
3. Download the `Samsung-M11-A11-Linux-4.19-AnyKernel-<revision>` artifact.

The artifact contains the AnyKernel3 ZIP, resolved kernel `.config`, build
metadata, and SHA-256 checksums. Artifacts are retained for 14 days. The build
configuration and device tree are A11-derived; M11 compatibility and booting
on physical hardware have not been verified. Treat the ZIP as experimental
and do not install it without a recoverable stock boot image.

If compilation fails, the workflow also uploads `kernel-build.log` as a
seven-day diagnostic artifact.
