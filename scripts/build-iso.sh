#!/usr/bin/env bash
set -Eeuo pipefail

VERSION=26.04.1
ISO_NAME="ubuntu-${VERSION}-live-server-amd64.iso"
BASE_URL="https://releases.ubuntu.com/26.04/"
WORK="${RUNNER_TEMP:-/tmp}/gaming-os-build"
OUT="${GITHUB_WORKSPACE:-$PWD}/GamingOS-1.0-Ubuntu-${VERSION}-LTS-amd64.iso"
mkdir -p "$WORK/download" "$WORK/extracted"
cd "$WORK/download"

echo "Downloading official Ubuntu ${VERSION} LTS installer..."
curl --fail --location --retry 3 --output "$ISO_NAME" "${BASE_URL}${ISO_NAME}"
curl --fail --location --retry 3 --output SHA256SUMS "${BASE_URL}SHA256SUMS"
grep "  ${ISO_NAME}$" SHA256SUMS > SHA256SUMS.selected
sha256sum --check SHA256SUMS.selected

echo "Extracting boot configuration from official installer..."
xorriso -osirrox on -indev "$WORK/download/$ISO_NAME" -extract / "$WORK/extracted"
GRUB="$WORK/extracted/boot/grub/grub.cfg"
test -f "$GRUB"
test -f "$WORK/extracted/casper/vmlinuz"
test -f "$WORK/extracted/casper/initrd"

mkdir -p "$WORK/extracted/nocloud"
cat > "$WORK/extracted/nocloud/user-data" <<'USERDATA'
#cloud-config
autoinstall:
  version: 1
  interactive-sections:
    - storage
    - identity
  locale: en_US.UTF-8
  keyboard:
    layout: us
  packages:
    - kubuntu-desktop
    - flatpak
    - gamemode
    - mangohud
    - mesa-utils
    - vulkan-tools
    - steam-devices
    - git
    - curl
  updates: security
  shutdown: reboot
USERDATA
cat > "$WORK/extracted/nocloud/meta-data" <<'METADATA'
instance-id: gaming-os-1-0
local-hostname: gaming-os
METADATA

cat >> "$GRUB" <<'GRUBENTRY'

menuentry 'Gaming OS 1.0 — Install Ubuntu + KDE Gaming Desktop' {
    set gfxpayload=keep
    linux /casper/vmlinuz quiet autoinstall ds=nocloud\;s=/cdrom/nocloud/ ---
    initrd /casper/initrd
}
GRUBENTRY

echo "Rebuilding hybrid ISO while preserving original boot records..."
xorriso -indev "$WORK/download/$ISO_NAME" -outdev "$OUT" \
  -map "$GRUB" /boot/grub/grub.cfg \
  -map "$WORK/extracted/nocloud" /nocloud \
  -boot_image any replay

test -s "$OUT"
sha256sum "$OUT" > "${OUT}.sha256"
echo "Built: $OUT"
ls -lh "$OUT" "${OUT}.sha256"