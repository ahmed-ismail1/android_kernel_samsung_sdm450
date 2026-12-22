# Galaxy A11 4.19 port checklist

This file is a working gate for the A11 port. Build checks can be completed
locally; runtime items require physical hardware or a matching, model-specific
boot image.

## Inputs to confirm

- Exact model: SM-A115F
- Android boot partition layout
- Stock 4.9 kernel DTS/DTBO
- Stock boot arguments
- Verified PMIC, display, touch, modem, Wi-Fi, camera, storage, and USB setup

## Build gates

- [x] Translate the 4.9 A11 defconfig through 4.19 Kconfig
- [x] Build generic MSM8953/SDM450 `Image.gz` locally
- [x] A11-derived baseline defconfig resolves cleanly
- [x] Build the three A11 overlay base DTBs
- [x] Compile all ten Samsung HS70 DTBO revisions
- [ ] Build `Image.gz` with the A11-derived baseline defconfig
- [ ] Recovery boots and exposes storage
- [ ] Android boot reaches the launcher
- [ ] Display and touch respond
- [ ] Modem and cellular voice/data work
- [ ] Wi-Fi and Bluetooth work
- [ ] Charging and thermal management are stable
- [ ] Storage, camera, USB, and sensors work
- [ ] Clean reboot and 24-hour stability test pass

The Samsung board Kconfig and HS70 DTS/DTBO layer now compile against the 4.19
Qualcomm base. This does not establish hardware compatibility; the next gates
are a full A11-derived kernel build, Samsung driver/API integration, and device
boot testing.
