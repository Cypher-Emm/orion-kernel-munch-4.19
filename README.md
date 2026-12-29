# Orion Kernel 4.19 — POCO F4 (`munch`)

Standalone Linux **4.19.157** kernel built specifically for **HyperOS 1 / Android 14** on the **POCO F4 / Redmi K40S (`munch`)**, based on Xiaomi's official `munch-s-oss` source with **BakaSU**, **SuSFS v2.4.0**, and **bypass charging**.

## Features
- **Pure `munch-s-oss` stock behavior** — keeps Xiaomi's original SM8250 scheduler, display, audio, camera, charging, and modem drivers.
- **BakaSU (`v4.2.0` / `32800`)** with multi-manager support (**BakaSU**, **noroiSU**, **BjiiSu**, **KOWSU**, **KernelSU**).
- **SuSFS `v2.4.0`** inline hooks (sus_path, sus_mount, sus_kstat, spoof_uname, hide symbols, spoof cmdline, open_redirect, sus_map, priority UID filter).
- **True bypass charging** via `/sys/class/power_supply/battery/bypass_charging` (auto-disables on unplug, `<= 15%`, `> 48°C`, and shutdown).
- **Safe AnyKernel3 packaging** — replaces only the `boot` `Image`, leaving your stock ramdisk, `vendor_boot`, `dtb`, and `dtbo` untouched.
- Companion module with offline WebUI: [Orion Kernel Tweaks](https://github.com/Cypher-Emm/orion-kernel-tweaks).

## Branches & Builds
- **`main`** — stable releases. Running **Actions → Build Orion Kernel 4.19** on `main` publishes a GitHub Release with an auto-generated changelog.
- **`test`** — testing builds only. Uploads a build artifact zip without touching Releases.

## Manual Build
Requires AOSP Clang (tested with `13289611`) and `gcc-aarch64-linux-gnu` / `gcc-arm-linux-gnueabi`:
```sh
export PATH=/path/to/clang/bin:$PATH
bash orion/build.sh
```

## Credits & License
Licensed under **GPL-2.0** (see [`COPYING`](COPYING)).
- **Xiaomi / MiCode** — [`Xiaomi_Kernel_OpenSource`](https://github.com/MiCode/Xiaomi_Kernel_OpenSource) (`munch-s-oss` base source)
- **Baka-SU** — [`Baka-SU/BakaSU`](https://github.com/Baka-SU/BakaSU) (plus `noroiSU` & `BjiiSu` manager signatures)
- **simonpunk** — [`susfs4ksu`](https://gitlab.com/simonpunk/susfs4ksu) (SuSFS)
- **JackA1ltman** — [`NonGKI_Kernel_Build_2nd`](https://github.com/JackA1ltman/NonGKI_Kernel_Build_2nd) (SuSFS v2.4.0 4.19 patch & inline hooks)
- **olzhas0986** & **Lucky Franzacky** — bypass charging for `munch` (`smb5-lib-munch`)
- **osm0sis** — [AnyKernel3](https://github.com/osm0sis/AnyKernel3)
- Reference SM8250 community trees: `liyafe1997`, `bimoalfarrabi`, `Impqxr`, `EmanuelCN`, `UtsavBalar1231`, `AstideLabs`.
