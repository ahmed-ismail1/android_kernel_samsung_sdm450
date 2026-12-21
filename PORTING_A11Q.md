# Galaxy A11 4.19 port checklist

This file is a working gate for the A11 port. No item is complete until it is
verified on physical hardware or from a matching, model-specific boot image.

## Inputs to confirm

- Exact model: SM-A115F or another regional variant
- Android boot partition layout
- Stock 4.9 kernel DTS/DTBO
- Stock boot arguments
- Verified PMIC, display, touch, modem, Wi-Fi, camera, storage, and USB setup

## Build gates

- [ ] Generic MSM8953/SDM450 `Image.gz` builds in clean CI
- [ ] A11Q-specific defconfig resolves cleanly
- [ ] A11Q DTS/DTBO compiles without unresolved aliases
- [ ] Recovery boots and exposes storage
- [ ] Android boot reaches the launcher
- [ ] Display and touch respond
- [ ] Modem and cellular voice/data work
- [ ] Wi-Fi and Bluetooth work
- [ ] Charging and thermal management are stable
- [ ] Storage, camera, USB, and sensors work
- [ ] Clean reboot and 24-hour stability test pass
