# Gaming OS 1.0 build plan

## Current status
This branch establishes the project definition and build scaffold only. It does not generate a bootable ISO. The root file named `GamingOS-1.0-Ubuntu-26.04-LTS-amd64.iso` is a 1-byte placeholder and must not be flashed or distributed as installation media.

## Reproducible build steps
1. Select a supported Ubuntu amd64 base image. Pin the exact release, point version, official download URL, and SHA-256 checksum in a versioned manifest.
2. Build in a clean, reproducible Linux environment using Ubuntu-compatible image customization tooling.
3. Version-control the desktop-session choice and explicit package manifest.
4. Install gaming prerequisites from trusted Ubuntu repositories; document package versions and licensing.
5. Apply the shared Gaming OS interface and select the S30 or P710 edition profile.
6. Include only original or properly licensed boot artwork and theme assets.
7. Build in CI or another clean environment. Publish the package manifest, build log, checksum, and image artifact together.
8. Validate UEFI boot and installation in a VM before testing target hardware.
9. Record GPU, network, audio, storage, suspend/resume, installer, and recovery tests separately for S30 and P710.

## Release gates
- [ ] Ubuntu base release and source checksum pinned.
- [ ] Package manifest and build scripts committed.
- [ ] Edition profiles validate.
- [ ] Actual boot artwork assets included and licensed.
- [ ] Installer boots in UEFI mode and installs in a test VM.
- [ ] Installed system reboots successfully.
- [ ] S30 hardware validation recorded.
- [ ] P710 hardware validation recorded.
- [ ] Final ISO checksum and build provenance published.

## Notes
Windows 7 / Windows 8.1 references describe the desired interface style; Windows binaries and components are not included. Aero-like translucency must be implemented with Linux desktop components. Visual references do not automatically configure a bootloader splash. Never publish an empty placeholder under an ISO filename.
