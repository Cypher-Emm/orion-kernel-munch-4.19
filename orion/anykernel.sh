### AnyKernel3 script for Orion Kernel 4.19 on POCO F4 (munch)
## AnyKernel3 by osm0sis @ xda-developers
## Preserves stock ramdisk, vendor_boot, dtb, and dtbo partitions.

properties() { '
kernel.string=Orion Kernel 4.19 (@VERSION@) for POCO F4 (munch) - HyperOS 1
do.devicecheck=1
do.modules=0
do.systemless=0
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

## boot: replace kernel Image only; stock ramdisk/dtb/dtbo stay untouched
BLOCK=boot;
IS_SLOT_DEVICE=1;
SLOT_SELECT=active;
RAMDISK_COMPRESSION=auto;
PATCH_VBMETA_FLAG=0;
NO_MAGISK_CHECK=1;

. tools/ak3-core.sh;

split_boot;
flash_boot;
