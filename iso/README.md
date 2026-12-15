# RoseOS live image

RoseOS will maintain its own live image profile based on CachyOS-compatible image tooling.

## Current status

No bootable RoseOS ISO profile exists yet. This directory documents the build direction; the actual profile will be added after the initial package set, boot flow and live-session requirements are defined.

## Build approach

CachyOS maintains CachyOS-Live-ISO, whose documented workflow uses its buildiso.sh wrapper and ArchISO/mkarchiso tooling, with CachyOS-specific dependencies and configuration. RoseOS should use that project as the technical reference and validate its build dependencies and licensing before adapting scripts.

The RoseOS profile must be maintained in this repository and own its package selection, live environment, defaults, branding and release metadata. Do not simply rename or redistribute the CachyOS desktop image.

## Compatibility policy

The initial target is x86_64 hardware with a broadly compatible baseline. Do not require an optimized x86-64-v3 or x86-64-v4 CPU tier in the first image. Optional optimized packages can be evaluated separately after compatibility detection and fallback behavior are implemented.

## First milestone

The first milestone is a developer/live image, not an installer. Test:

- UEFI boot in a virtual machine and on physical hardware;
- hardware discovery and graphics fallback;
- networking and package repository access;
- logs, reboot and shutdown;
- boot and live-session behavior with the selected kernel.

Do not describe the image as installable until disk installation, bootloader setup, encryption choices, failure recovery and update behavior have been implemented and tested.

## Upstream references

- [CachyOS Live ISO build project](https://github.com/CachyOS/CachyOS-Live-ISO)
- [CachyOS project](https://cachyos.org/)
- [CachyOS kernel and repository notes](https://github.com/CachyOS/linux-cachyos)
