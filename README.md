# Gaming OS 1.0

Ubuntu-based gaming desktop project for Lenovo ThinkStation S30 and P710.

## Platform
- Upstream: Ubuntu 26.04.1 LTS.
- Architecture: amd64 / x86_64.
- Installation target: UEFI-capable PCs.
- Project version: 1.0.
- Not based on Bazzite or Windows 12.

## Shared interface design
- Windows 7-inspired classic Start menu.
- Windows 8 / 8.1-inspired colorful full-screen tile launcher.
- Custom Windows 7 Aero-inspired translucent taskbar.
- Machine-specific boot artwork and visual identity.

## Editions
- **S30 — Kenari:** blue/cyan Cyberpunk-style identity and progress bar.
- **P710 — Mommy:** pink/magenta identity, RGB accents, and pink-to-cyan progress bar.

## 358 MB installer target
The project targets an ISO file of exactly **358,000,000 bytes**. The current build workflow creates a padded Ubuntu 26.04.1 Mini ISO network-installer bootstrap. It is not yet a complete customized Gaming OS desktop installer and requires internet access to download the selected Ubuntu installation components. Custom S30/P710 artwork and desktop integration remain future build work.

See [the exact-size installer build notes](docs/BUILD-358MB.md) and [the build plan](docs/BUILD.md).
