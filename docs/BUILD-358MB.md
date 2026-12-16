# Exact-size 358 MB network installer

The requested output size is **358,000,000 bytes exactly** (decimal MB).

The build workflow downloads the official Ubuntu 26.04.1 Mini ISO for AMD64, verifies its published SHA-256 checksum, and pads the file to the exact requested byte count. The added trailing bytes do not alter the embedded ISO filesystem.

**Important:** Ubuntu describes Mini ISO as a small image used to choose and download another Ubuntu image for installation. This output is therefore a network-installer bootstrap, not a complete Gaming OS desktop/live image. It currently does not include the custom S30/P710 boot artwork, the custom desktop, or preinstalled gaming software. A network connection is required to continue installation. The 358 MB file size is achieved partly through trailing padding; it does not represent 358 MB of installed software.

Source: Ubuntu 26.04.1 Mini ISO AMD64 release. The source checksum is pinned in `scripts/build-exact-iso.sh`.

## Build

Run the GitHub Actions workflow **Build Gaming OS 1.0 358 MB network installer** manually, or push changes to its watched files on `gaming-os-1.0`.

The workflow validates the source checksum, exact output byte count, ISO filesystem, and El Torito boot catalog. It uploads the result as a 30-day workflow artifact.

Artifact filename:
`GamingOS-1.0-Ubuntu-26.04.1-Network-Installer-358MB.iso`

The final artifact is not published until the workflow succeeds.
