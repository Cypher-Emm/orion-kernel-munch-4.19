#!/usr/bin/env bash
# Build script for Orion Kernel 4.19 (POCO F4 / munch, HyperOS 1 / Android 14)
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
OUT="${OUT:-$ROOT/out}"
DEFCONFIG="${DEFCONFIG:-munch_defconfig}"
VERSION="${VERSION:-4.19.315-Orion}"
ZIP_NAME="${ZIP_NAME:-OrionKernel-4.19.315-munch-HyperOS.zip}"
JOBS="${JOBS:-$(nproc --all)}"

export ARCH=arm64
export SUBARCH=arm64
export KBUILD_BUILD_USER="${KBUILD_BUILD_USER:-Cypher-Emm}"
export KBUILD_BUILD_HOST="${KBUILD_BUILD_HOST:-orion-ci}"

# Match proven SM8250 4.19 toolchain invocation (Clang + lld + GNU binutils, no LLVM_IAS=1)
MAKE_FLAGS=(
  O="$OUT"
  ARCH=arm64
  SUBARCH=arm64
  CC=clang
  LD=ld.lld
  AR=llvm-ar
  NM=llvm-nm
  OBJCOPY=llvm-objcopy
  OBJDUMP=llvm-objdump
  STRIP=llvm-strip
  CROSS_COMPILE=aarch64-linux-gnu-
  CROSS_COMPILE_ARM32=arm-linux-gnueabi-
  CROSS_COMPILE_COMPAT=arm-linux-gnueabi-
  CLANG_TRIPLE=aarch64-linux-gnu-
)

echo "==> Configuring $DEFCONFIG"
make -C "$ROOT" "${MAKE_FLAGS[@]}" "$DEFCONFIG"

echo "==> Verifying critical configs"
for sym in CONFIG_BOARD_MUNCH CONFIG_QPNP_SMB5_MUNCH CONFIG_EROFS_FS CONFIG_QCA_CLD_WLAN CONFIG_KSU CONFIG_KSU_SUSFS CONFIG_NOMOUNT CONFIG_BUILD_ARM64_UNCOMPRESSED_KERNEL; do
  grep -q "^${sym}=y" "$OUT/.config" || { echo "ERROR: ${sym}=y missing in .config!" >&2; exit 1; }
done
echo "    All critical configs verified."

echo "==> Building Image ($JOBS jobs)"
make -C "$ROOT" "${MAKE_FLAGS[@]}" -j"$JOBS" Image

IMAGE="$OUT/arch/arm64/boot/Image"
if [ ! -f "$IMAGE" ]; then
  echo "ERROR: $IMAGE not produced!" >&2
  exit 1
fi

if [ "${BUILD_DTBS:-0}" = "1" ]; then
  echo "==> Verifying dtbs compile"
  make -C "$ROOT" "${MAKE_FLAGS[@]}" -j"$JOBS" dtbs
fi

echo "==> Packaging AnyKernel3 zip: $ZIP_NAME"
AK_DIR="$OUT/AnyKernel3"
rm -rf "$AK_DIR"
git clone --depth=1 https://github.com/osm0sis/AnyKernel3.git "$AK_DIR"
rm -rf "$AK_DIR/.git" "$AK_DIR/.github" "$AK_DIR/README.md" "$AK_DIR/Image" "$AK_DIR/Image.gz" "$AK_DIR/dtb" "$AK_DIR/dtbo.img"
cp -f "$IMAGE" "$AK_DIR/Image"
sed "s/@VERSION@/$VERSION/g" "$ROOT/orion/anykernel.sh" > "$AK_DIR/anykernel.sh"
chmod 0755 "$AK_DIR/anykernel.sh"

(cd "$AK_DIR" && zip -r9 "$OUT/$ZIP_NAME" . -x '*.git*')
echo "==> Done: $OUT/$ZIP_NAME"
ls -lh "$OUT/$ZIP_NAME"
