# Galaxy A11 4.19 port checklist

This file is a working gate for the A11 port. No item is complete until it is
verified on physical hardware or from a matching, model-specific boot image.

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
- [ ] Build `Image.gz` with the A11-derived baseline defconfig
- [ ] A11Q DTS/DTBO compiles without unresolved aliases
- [ ] Recovery boots and exposes storage
- [ ] Android boot reaches the launcher
- [ ] Display and touch respond
- [ ] Modem and cellular voice/data work
- [ ] Wi-Fi and Bluetooth work
- [ ] Charging and thermal management are stable
- [ ] Storage, camera, USB, and sensors work
- [ ] Clean reboot and 24-hour stability test pass

The merged defconfig deliberately does not claim board support yet:
`CONFIG_ARCH_ZQL1871` and the Samsung DT integration are absent from the
current 4.19 base. The next code port is the board Kconfig/DTS/DTBO layer,
followed by any Samsung driver changes needed to compile and boot.
