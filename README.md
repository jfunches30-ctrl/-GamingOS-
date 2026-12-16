# Gaming OS 1.0

**Gaming OS** is a custom Ubuntu-based gaming desktop project for the household Lenovo ThinkStation S30 and P710 workstations.

> Gaming OS is a customization layer built on Ubuntu. It is not Windows XP, does not contain Microsoft Windows source code, and does not replace the Ubuntu kernel or package base.

## Version 1.0 platform
- **Upstream base:** Ubuntu 26.04.1 LTS (Resolute Raccoon), amd64.
- **Project version:** 1.0 (initial project definition and build preparation).
- **Architecture:** x86_64 (amd64).
- **Desktop direction:** KDE Plasma configured with a classic Windows XP-inspired desktop layout.
- **Launcher design:** Windows 7-style Start menu plus an optional Windows 8/8.1-inspired full-screen tile launcher.
- **Taskbar/panel:** Custom translucent, Aero-inspired panel.
- **Gaming direction:** Steam, Lutris, Heroic Games Launcher, Proton support, MangoHud, GameMode, Flatpak, and controller support where available.

## What “based on Windows XP” means
Windows XP is the visual reference: a recognizable Start control, taskbar, desktop icons, simple window organization, and Luna-like palette choices. Gaming OS itself is based on Ubuntu 26.04.1 LTS, not Windows XP.

The selected interface is a hybrid rather than a pixel-for-pixel Windows clone:
- Windows XP-inspired desktop identity and Luna-style color presets.
- Windows 7-style classic Start menu.
- Windows 8/8.1-style colorful tile launcher as an optional full-screen view.
- Windows 7 Aero-inspired translucent taskbar/panel.

## Workstation theme presets
| Preset | Workstation | Colors and identity |
|---|---|---|
| **S30 Blue Cyberpunk** | Kenari's ThinkStation S30 | Electric blue and cyan, neon city, blue/cyan panel accents, S30 boot artwork |
| **P710 Pink Cyberpunk** | Mommy's ThinkStation P710 | Pink and magenta with RGB accents, neon city, pink/magenta panel accents, P710 boot artwork |
| **Classic XP Luna Blue** | Shared | XP-inspired blue taskbar and green Start accent |
| **Classic XP Silver** | Shared | Silver/graphite surfaces with blue accents |
| **Classic XP Olive** | Shared | Olive-green and warm-neutral surfaces |

The S30 and P710 profiles change appearance only; they do not change the underlying Ubuntu base or system packages.

## Repository status
This repository is being prepared for the 1.0 build. The existing file named `GamingOS-1.0-Ubuntu-26.04-LTS-amd64.iso 🎮🐧` is a 1-byte placeholder and is **not an installable ISO**. Do not flash it to a USB drive or attempt to install it.

The build scripts and configuration are starter materials. They must be tested on virtual machines and then on supported hardware before a real installation image is published. No successful ISO build or hardware validation is claimed yet.

## Hardware targets
- Lenovo ThinkStation S30 — UEFI, amd64; S30 Blue Cyberpunk profile.
- Lenovo ThinkStation P710 — UEFI, amd64; P710 Pink Cyberpunk profile.

Check each workstation's actual GPU, firmware settings, storage layout, and driver compatibility before installing. Back up important data first.

## Build preparation
Read [docs/BUILD.md](docs/BUILD.md) for the planned image workflow and [docs/DESIGN.md](docs/DESIGN.md) for the interface and theme specification.

The package installer in `scripts/install-gaming-packages.sh` is a post-install setup script, not an ISO builder. Run it only on a fresh Ubuntu 26.04.1 LTS test installation after reviewing it.

## Project exclusions
- Bazzite is not a base or component of Gaming OS.
- Windows 12 is not a base.
- Retired household Windows releases are not used as the OS foundation.
- Windows XP is a visual inspiration only; no Microsoft Windows binaries or source code are included.