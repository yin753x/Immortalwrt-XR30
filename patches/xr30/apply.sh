#!/bin/bash
# Add CMCC XR30 NAND (U-Boot mod) device to padavanonly openwrt-25.12-flowoffload-mtwifi.
# Ported from openwrt-24.10-6.6 cmcc_xr30-nand; DTS adapted to 25.12 FIT/overlay layout
# (partition layout identical to cmcc_rax3000m NAND overlay).
set -euo pipefail
SRC="${1:?usage: apply.sh <openwrt-src-dir>}"
HERE="$(cd "$(dirname "$0")" && pwd)"
cp -v "$HERE/target/linux/mediatek/dts/mt7981b-cmcc-xr30-nand.dts" "$SRC/target/linux/mediatek/dts/"
cp -v "$HERE/target/linux/mediatek/dts/mt7981b-cmcc-xr30-nand.dtso" "$SRC/target/linux/mediatek/dts/"
FILOGIC="$SRC/target/linux/mediatek/image/filogic.mk"
if grep -q "define Device/cmcc_xr30-nand" "$FILOGIC"; then
  echo "cmcc_xr30-nand already present, skip filogic.mk"
else
  cat >> "$FILOGIC" <<'EOF'

define Device/cmcc_xr30-nand
  DEVICE_VENDOR := CMCC
  DEVICE_MODEL := XR30 NAND
  DEVICE_VARIANT := (U-Boot mod)
  DEVICE_DTS := mt7981b-cmcc-xr30-nand
  DEVICE_DTS_OVERLAY := mt7981b-cmcc-xr30-nand
  DEVICE_DTS_DIR := ../dts
  DEVICE_DTC_FLAGS := --pad 4096
  DEVICE_DTS_LOADADDR := 0x43f00000
  DEVICE_PACKAGES := kmod-mt7915e kmod-mt7981-firmware mt7981-wo-firmware kmod-usb3 \
	automount f2fsck mkf2fs
  SUPPORTED_DEVICES += cmcc,xr30-nand
  KERNEL_LOADADDR := 0x44000000
  KERNEL := kernel-bin | gzip
  KERNEL_INITRAMFS := kernel-bin | lzma | \
	fit lzma $$(KDIR)/image-$$(firstword $$(DEVICE_DTS)).dtb with-initrd | pad-to 64k
  KERNEL_INITRAMFS_SUFFIX := -recovery.itb
  KERNEL_IN_UBI := 1
  UBOOTENV_IN_UBI := 1
  IMAGES := sysupgrade.itb
  IMAGE_SIZE := $$(shell expr 64 + $$(CONFIG_TARGET_ROOTFS_PARTSIZE))m
  IMAGE/sysupgrade.itb := append-kernel | \
	fit gzip $$(KDIR)/image-$$(firstword $$(DEVICE_DTS)).dtb external-static-with-rootfs | \
	pad-rootfs | append-metadata
  ARTIFACTS := nand-preloader.bin nand-bl31-uboot.fip
  ARTIFACT/nand-preloader.bin := mt7981-bl2 spim-nand-ddr4
  ARTIFACT/nand-bl31-uboot.fip := mt7981-bl31-uboot cmcc_rax3000m-nand
endef
TARGET_DEVICES += cmcc_xr30-nand
EOF
fi
grep -q "define Device/cmcc_xr30-nand" "$FILOGIC" || { echo "ERROR: device not added"; exit 1; }
echo "XR30 NAND device added"
