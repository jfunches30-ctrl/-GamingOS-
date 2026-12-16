#!/usr/bin/env bash
# Gaming OS 1.0 — post-install gaming package setup
# Target: a fresh Ubuntu 26.04 LTS amd64 installation.
# This is NOT an ISO builder and does not install the Gaming OS desktop theme.

set -Eeuo pipefail

if [[ "${EUID}" -ne 0 ]]; then
  echo "Run with sudo: sudo bash $0" >&2
  exit 1
fi

if [[ ! -r /etc/os-release ]]; then
  echo "Cannot identify the operating system; aborting." >&2
  exit 1
fi

. /etc/os-release
if [[ "${ID:-}" != "ubuntu" ]]; then
  echo "Gaming OS setup currently targets Ubuntu only. Detected: ${ID:-unknown}" >&2
  exit 1
fi

echo "Gaming OS 1.0 package setup for Ubuntu ${VERSION_ID:-unknown}"
echo "Review the package list before continuing."

export DEBIAN_FRONTEND=noninteractive
apt-get update

# Core desktop and commonly used gaming utilities from Ubuntu repositories.
# Package availability can vary by Ubuntu point release and enabled components.
packages=(
  curl
  ca-certificates
  git
  flatpak
  mesa-utils
  vulkan-tools
  gamemode
  mangohud
  steam-devices
  plasma-desktop
  sddm
  dolphin
  konsole
)

apt-get install -y "${packages[@]}"

# Add Flathub for this machine's user; no games are installed automatically.
if command -v flatpak >/dev/null 2>&1; then
  flatpak remote-add --if-not-exists --user flathub https://flathub.org/repo/flathub.flatpakrepo || true
fi

echo
echo "Package setup finished. Reboot and select Plasma at the login screen."
echo "Next: configure the Gaming OS Start menu, tile launcher, taskbar, and S30/P710 theme."
echo "GPU drivers, Steam availability, and controller support must be checked for this hardware."