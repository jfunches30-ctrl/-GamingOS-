# Gaming OS 1.0 build preparation

## Base
Target Ubuntu 26.04.1 LTS amd64. Build and test inside a disposable virtual machine first. Do not use the 1-byte ISO placeholder currently present in the repository.

## Current scope
This repository currently defines the 1.0 platform and provides a post-install package setup helper. It does not yet produce a bootable custom ISO.

## Recommended staged workflow
1. Obtain the official Ubuntu 26.04.1 LTS amd64 installation image from Ubuntu.
2. Verify its published checksum and signature using Ubuntu's official instructions.
3. Install it in a UEFI virtual machine with a clean virtual disk.
4. Apply the Gaming OS package setup script after reviewing its package list.
5. Implement the KDE Plasma layout and theme presets described in DESIGN.md.
6. Add branding and boot artwork only after verifying licensing and image dimensions.
7. Build a reproducible live installer using a maintained Ubuntu-compatible image-building tool.
8. Test boot, installation, graphics, audio, networking, Steam launch, suspend/resume, and controllers in a VM and on each target workstation.
9. Publish a real ISO, SHA256SUMS file, build logs, and release notes only after successful end-to-end testing.

## Package script
Run from a fresh Ubuntu 26.04.1 LTS install:
```bash
sudo bash scripts/install-gaming-packages.sh
```
The script is a starting helper. Package names and availability may change; failed optional packages should be reviewed rather than bypassed. It does not configure GPU drivers automatically and does not create the Gaming OS theme.

## Safety
- Back up user data before any OS installation.
- Do not run the setup script on a production workstation without testing.
- Do not assume the S30 and P710 have identical GPU or firmware requirements.
- Do not overwrite the existing placeholder ISO with an unverified file.