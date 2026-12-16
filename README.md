# Gaming OS 1.0

Ubuntu-based gaming desktop project for Lenovo ThinkStation S30 and P710.

> **Status:** 1.0 project foundation. This repository does not yet contain a bootable ISO. The ISO-named root file is a 1-byte placeholder, not installation media.

## Platform
- Base: Ubuntu (the exact Ubuntu release and source-image checksum must be pinned before image building).
- Architecture: amd64 / x86_64.
- Installation target: UEFI-capable PCs.
- Project version: 1.0.
- Not based on Bazzite or Windows 12.

## Shared interface
- Windows 7-inspired classic Start menu.
- Windows 8 / 8.1-inspired colorful full-screen tile launcher.
- Custom Windows 7 Aero-inspired translucent taskbar.
- Original Gaming OS branding and machine-specific boot artwork.

## Editions
### S30 — Kenari
Blue/cyan Cyberpunk-style boot artwork, Lenovo ThinkStation S30 identification, blue-cyan progress bar, and matching desktop accents.

### P710 — Mommy
Pink/magenta Cyberpunk-style boot artwork, Lenovo ThinkStation P710 identification, pink-to-cyan progress bar, and matching desktop accents with RGB details.

Both editions share the same Ubuntu-based platform and interface design. Machine branding, artwork, and accent profiles remain separate.

## Repository layout
- `docs/BUILD.md`: reproducible image build plan and release gates.
- `docs/EDITION-PROFILES.md`: S30/P710 specifications.
- `config/editions/`: machine-readable profiles.
- `scripts/verify-project.sh`: structure and JSON validation.

See [the build plan](docs/BUILD.md).
