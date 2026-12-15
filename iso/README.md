# RoseOS live image

The intended image builder is Arch Linux's official archiso toolchain (mkarchiso).

## Current status

No bootable RoseOS ISO profile exists yet. This directory documents the build entry point; the profile will be added after the initial package set, boot flow and live-session requirements are defined.

## Planned profile

A future profile will contain the standard ArchISO profile structure, including:

- profiledef.sh
- packages.x86_64
- pacman.conf
- airootfs/ for live-environment configuration
- bootloader assets and configuration

Use the upstream Arch Linux releng profile as a reference rather than copying undocumented assumptions. Build from a clean Arch Linux environment with mkarchiso, then test UEFI boot, hardware discovery, networking, logging and shutdown in both a VM and physical hardware.

The first milestone is a developer/live image, not an installer. Do not describe it as installable until disk installation, bootloader setup, encryption choices, failure recovery and update behavior have been implemented and tested.

## Upstream references

- [Archiso profile documentation](https://github.com/archlinux/archiso/blob/master/docs/README.profile.rst)
- [mkarchiso manual](https://man.archlinux.org/man/mkarchiso.1.en)
