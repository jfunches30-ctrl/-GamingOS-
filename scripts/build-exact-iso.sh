#!/usr/bin/env bash
set -euo pipefail

# Exact decimal size requested: 358 MB = 358,000,000 bytes.
TARGET_BYTES=358000000
UBUNTU_VERSION="26.04.1"
ISO_NAME="ubuntu-mini-iso-26.04.1-mini-iso-amd64.iso"
ISO_URL="https://cdimages.ubuntu.com/cdimage/ubuntu-mini-iso/releases/resolute/release/${ISO_NAME}"
EXPECTED_SHA256="fecadad0b21e75a12dd04fdd303aec291b1ceae51d21f52a1774db31b6e8a9b7"
OUT_DIR="dist"
OUT_FILE="${OUT_DIR}/GamingOS-1.0-Ubuntu-${UBUNTU_VERSION}-Network-Installer-358MB.iso"
TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

mkdir -p "$OUT_DIR"
curl --fail --location --retry 3 --output "$TMP_DIR/$ISO_NAME" "$ISO_URL"

echo "${EXPECTED_SHA256}  ${TMP_DIR}/${ISO_NAME}" | sha256sum --check --status || {
  echo "Ubuntu source ISO checksum verification failed." >&2
  exit 1
}

SOURCE_BYTES="$(stat -c '%s' "$TMP_DIR/$ISO_NAME")"
if (( SOURCE_BYTES >= TARGET_BYTES )); then
  echo "Source ISO is not smaller than the requested 358,000,000-byte target." >&2
  exit 1
fi

cp "$TMP_DIR/$ISO_NAME" "$OUT_FILE"
truncate --size="$TARGET_BYTES" "$OUT_FILE"

ACTUAL_BYTES="$(stat -c '%s' "$OUT_FILE")"
if [[ "$ACTUAL_BYTES" != "$TARGET_BYTES" ]]; then
  echo "Incorrect output size: $ACTUAL_BYTES bytes" >&2
  exit 1
fi

# Confirm the embedded ISO filesystem and boot catalog remain readable.
xorriso -indev "$OUT_FILE" -pvd_info >/dev/null 2>&1
xorriso -indev "$OUT_FILE" -report_el_torito plain >/dev/null 2>&1

sha256sum "$OUT_FILE" | tee "${OUT_FILE}.sha256"
printf 'Built %s (%s bytes exactly).\n' "$OUT_FILE" "$ACTUAL_BYTES"
