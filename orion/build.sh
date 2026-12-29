#!/usr/bin/env bash
# Build script for Orion Kernel 4.19 (POCO F4 / munch, HyperOS 1 / Android 14)
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
OUT="${OUT:-$ROOT/out}"
DEFCONFIG="${DEFCONFIG:-vendor/munch_user_defconfig}"
VERSION="${VERSION:-4.19.157-Orion}"
ZIP_NAME="${ZIP_NAME:-OrionKernel-4.19.157-munch-HyperOS.zip}"
JOBS="${JOBS:-$(nproc --all)}"

export ARCH=arm64
export SUBARCH=arm64
export KBUILD_BUILD_USER="${KBUILD_BUILD_USER:-Cypher-Emm}"
export KBUILD_BUILD_HOST="${KBUILD_BUILD_HOST:-orion-ci}"

MAKE_FLAGS=(
  O="$OUT"
  ARCH=arm64
  CC=clang
  CROSS_COMPILE=aarch64-linux-gnu-
  CROSS_COMPILE_COMPAT=arm-linux-gnueabi-
  CLANG_TRIPLE=aarch64-linux-gnu-
  LLVM=1
  LLVM_IAS=1
)

echo "==> Configuring $DEFCONFIG"
make -C "$ROOT" "${MAKE_FLAGS[@]}" "$DEFCONFIG"

echo "==> Building Image ($JOBS jobs)"
make -C "$ROOT" "${MAKE_FLAGS[@]}" -j"$JOBS" Image

IMAGE="$OUT/arch/arm64/boot/Image"
if [ ! -f "$IMAGE" ]; then
  echo "ERROR: $IMAGE not produced!" >&2
  exit 1
fi

echo "==> Packaging AnyKernel3 zip: $ZIP_NAME"
AK_DIR="$OUT/AnyKernel3"
if [ ! -d "$AK_DIR" ]; then
  git clone --depth=1 https://github.com/osm0sis/AnyKernel3.git "$AK_DIR"
fi
rm -rf "$AK_DIR/.git" "$AK_DIR/.github" "$AK_DIR/README.md" "$AK_DIR/Image" "$AK_DIR/Image.gz" "$AK_DIR/dtb" "$AK_DIR/dtbo.img"
cp -f "$IMAGE" "$AK_DIR/Image"
sed "s/@VERSION@/$VERSION/g" "$ROOT/orion/anykernel.sh" > "$AK_DIR/anykernel.sh"
chmod 0755 "$AK_DIR/anykernel.sh"

(cd "$AK_DIR" && zip -r9 "$OUT/$ZIP_NAME" . -x '*.git*')
echo "==> Done: $OUT/$ZIP_NAME"
ls -lh "$OUT/$ZIP_NAME"
