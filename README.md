# Orion Kernel 4.19 (POCO F4 / `munch`)

Stock-behaviour **HyperOS 1 / Android 14** Linux `4.19.315` kernel for **POCO F4 (`munch`)**, built on a unified SM8250 Android 14 tree (`liyafe1997/kernel_xiaomi_sm8250_mod`, branch `android14-stable-mod`) with only:

- **BakaSU `v4.2.0` (`32800`)** — multi-manager support (`BakaSU`, `noroiSU`, `BjiiSu`, `KOWSU`, official `KernelSU`).
- **SuSFS `v2.4.0`** inline hooks (`sus_path`, `sus_mount`, `sus_kstat`, `spoof_uname`, hide symbols, `spoof_cmdline_or_bootconfig`, `open_redirect`, `sus_map`, priority UID filter).
- **NoMount `v2.4.1`** built-in VFS path redirection (`CONFIG_NOMOUNT=y`).

No OC/UV, no bypass charging, no custom governors or non-stock tweaks.

## Packaging
- Replaces only the `boot` `Image` via AnyKernel3 (`BLOCK=boot`, `IS_SLOT_DEVICE=auto`, `RAMDISK_COMPRESSION=auto`, `PATCH_VBMETA_FLAG=auto`), leaving stock ramdisk, `vendor_boot`, `dtb`, and `dtbo` untouched.

## Manual Build
Requires **ZyCromerZ Clang 16.0.6** and `gcc-aarch64-linux-gnu` / `gcc-arm-linux-gnueabi`:
```sh
export PATH=/path/to/zyc-clang/bin:$PATH
BUILD_DTBS=1 bash orion/build.sh
```

## Credits & License
Licensed under **GPL-2.0** (see [`COPYING`](COPYING)).
- **liyafe1997** — [`kernel_xiaomi_sm8250_mod`](https://github.com/liyafe1997/kernel_xiaomi_sm8250_mod) (`android14-stable-mod` base)
- **LineageOS** — [`android_kernel_xiaomi_sm8250`](https://github.com/LineageOS/android_kernel_xiaomi_sm8250) (reference tree & `lineage-21` WLAN)
- **UtsavBalar1231** — upstream `android14-stable` SM8250 base
- **Baka-SU** — [`Baka-SU/BakaSU`](https://github.com/Baka-SU/BakaSU) (plus `noroiSU` & `BjiiSu` manager signatures)
- **simonpunk** — [`susfs4ksu`](https://gitlab.com/simonpunk/susfs4ksu) (SuSFS)
- **JackA1ltman** — [`NonGKI_Kernel_Build_2nd`](https://github.com/JackA1ltman/NonGKI_Kernel_Build_2nd) (SuSFS v2.4.0 4.19 patch)
- **maxsteeel** — [`nomount`](https://github.com/maxsteeel/nomount) (NoMount v2.4.1)
- **osm0sis** — [AnyKernel3](https://github.com/osm0sis/AnyKernel3)
