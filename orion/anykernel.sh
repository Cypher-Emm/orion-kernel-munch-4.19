### AnyKernel3 script for Orion Kernel 4.19 on POCO F4 (munch)
## AnyKernel3 by osm0sis @ xda-developers
## Preserves stock ramdisk, vendor_boot, dtb, and dtbo partitions.

properties() { '
kernel.string=Orion Kernel 4.19 (@VERSION@) for POCO F4 (munch) - HyperOS 1 / Android 14
do.devicecheck=1
do.modules=0
do.systemless=1
do.cleanup=1
do.cleanuponabort=0
device.name1=munch
device.name2=munchin
device.name3=munch_in
device.name4=
device.name5=
supported.versions=
supported.patchlevels=
supported.vendorpatchlevels=
'; } # end properties

## boot: replace kernel Image only; stock ramdisk, vendor_boot, dtb, and dtbo stay untouched
BLOCK=boot;
IS_SLOT_DEVICE=auto;
RAMDISK_COMPRESSION=auto;
PATCH_VBMETA_FLAG=auto;
NO_BLOCK_DISPLAY=1;

. tools/ak3-core.sh;

split_boot;
flash_boot;
