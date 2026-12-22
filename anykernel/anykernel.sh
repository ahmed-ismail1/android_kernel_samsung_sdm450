### AnyKernel setup
properties() { '
kernel.string=Linux 4.19 for Samsung Galaxy M11/A11 (experimental)
do.devicecheck=1
do.modules=0
do.systemless=1
do.cleanup=1
do.cleanuponabort=0
device.name1=a11q
device.name2=m11
device.name3=m11q
device.name4=SM-A115F
device.name5=SM-M115F
supported.versions=
supported.patchlevels=
supported.vendorpatchlevels=
'; }

### AnyKernel install
BLOCK=/dev/block/bootdevice/by-name/boot;
IS_SLOT_DEVICE=0;
RAMDISK_COMPRESSION=auto;
PATCH_VBMETA_FLAG=0;

. tools/ak3-core.sh;

dump_boot;
write_boot;
