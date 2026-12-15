# CachyOS base system

RoseOS uses CachyOS as its upstream distribution base. CachyOS itself is Arch Linux-based, but RoseOS follows CachyOS repositories, package integration and image-building conventions rather than assuming a plain Arch installation is the complete base.

This document describes current direction, not a finalized package manifest or installer specification.

## Distribution model

- CachyOS repositories and packages are the primary baseline for the host system.
- Arch repositories and packages may be used where compatible and useful; package provenance and repository priority must remain explicit.
- RoseOS software and integration defaults are packaged separately using PKGBUILD-compatible recipes.
- A signed RoseOS package repository is planned for RoseOS-owned packages.
- CachyOS has CPU-optimized repository variants. The first RoseOS image must not assume every machine supports x86-64-v3, x86-64-v4 or a vendor-specific microarchitecture. A conservative baseline and explicit capability detection are required before enabling optimized package tiers.
- The exact package-manager implementation must be validated. CachyOS documents a custom pacman fork with CachyOS-specific features and also describes alternatives that avoid that fork; RoseOS scripts must not assume those features are present in upstream pacman.

## System layers

| Layer | Initial direction | Notes |
| --- | --- | --- |
| Base and boot | CachyOS system base, systemd and upstream-compatible boot stack | Kernel and bootloader policy remain separate decisions. |
| Package management | CachyOS repositories, pacman-compatible package format, PKGBUILD/makepkg | Decide on pacman implementation after compatibility testing. |
| Kernel | CachyOS kernel offerings | Choose a default and fallback only after VM and physical-device tests. |
| Session and devices | systemd/logind, D-Bus, udev | Evaluate session/device access against Smithay backend requirements. |
| Graphics | Wayland, Mesa and hardware-specific Vulkan drivers | Exact driver set depends on the hardware test matrix. |
| Compositor | Smithay | A RoseOS-owned compositor process; not a widget toolkit. |
| Audio | PipeWire and WirePlumber | Integrate with desktop session lifecycle and portals. |
| Network | NetworkManager | Desktop UI should use supported system interfaces. |
| Authorization | polkit | RoseOS will need a session authentication agent. |
| Compatibility | XWayland, where useful | Optional compatibility layer, not the native display model. |
| Desktop integration | xdg-desktop-portal and suitable backend(s) | Backend selection depends on the shell and file-picker design. |

The table is an architectural direction, not a claim that all these packages are already installed or integrated.

## Package boundaries

The planned packaging groups are:

- **Base profile:** CachyOS packages and defaults required to boot and manage the machine.
- **RoseOS platform:** shared libraries, session integration, compositor and shell.
- **RoseOS desktop:** launcher, settings and first-party desktop applications.
- **Optional applications:** packages that should not be required to boot the desktop.

Keep packages small and composable. Prefer standard filesystem locations and systemd conventions, and use drop-ins, presets, tmpfiles and sysusers where appropriate. Package scripts must not silently start long-running services during installation.

## Image strategy

CachyOS maintains its own live ISO build project. Its documented build workflow uses a project script (buildiso.sh) around the ArchISO tooling, including mkarchiso, and prepares CachyOS-specific packages and configuration.

RoseOS will maintain its own image profile and package set, using the CachyOS Live ISO project as the integration reference. Before copying or adapting scripts, review their license, dependencies and update model. Do not blindly copy the full CachyOS desktop or branding.

The first image milestone is a bootable developer/live image for testing hardware discovery, networking and the graphical stack. It is not yet an automated installer. Installer UX, disk layout, encryption, bootloader, Secure Boot and recovery behavior need their own design and test plan.

## Update and release strategy

CachyOS is an Arch-based rolling distribution. RoseOS should test its package set against a coherent CachyOS repository state before publishing an image. A future release pipeline should:

1. build RoseOS packages in clean build environments compatible with CachyOS;
2. run package and integration checks against the selected CachyOS repositories;
3. test generic CPU compatibility and any optional optimized package targets;
4. sign RoseOS package artifacts and repository metadata;
5. build the ISO from a versioned RoseOS profile using the validated CachyOS-compatible image workflow;
6. publish checksums and image provenance.

Do not promise a tested update channel until that pipeline and repository are operational.

## Upstream references

- [CachyOS project](https://cachyos.org/)
- [CachyOS Live ISO build project](https://github.com/CachyOS/CachyOS-Live-ISO)
- [CachyOS kernel and repository notes](https://github.com/CachyOS/linux-cachyos)
