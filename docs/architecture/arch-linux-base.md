# Arch Linux base system

RoseOS is built on Arch Linux. This document describes the current integration direction; it is not yet a finalized package manifest or installer specification.

## Distribution model

- Upstream Arch repositories are the default source for the kernel, firmware, system services, libraries and general-purpose applications.
- RoseOS-owned software and integration defaults are packaged separately using PKGBUILD and makepkg.
- A signed RoseOS pacman repository is planned for distributing project packages. Packages should remain independently installable and upgradeable.
- Do not replace or fork pacman, systemd, the Linux kernel or other mature platform components without a documented technical reason.
- Initial image target: x86_64. Architecture expansion requires CI builds and hardware validation.

## System layers

| Layer | Initial direction | Notes |
| --- | --- | --- |
| Base and boot | Arch base, upstream Linux kernel, firmware, systemd | Kernel and bootloader policy remain separate decisions. |
| Package management | pacman, makepkg, PKGBUILD | Follow Arch package guidelines; build packages in clean environments. |
| Session and devices | systemd/logind, D-Bus, udev | Evaluate session/device access against Smithay's backend requirements. |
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

- **Base profile:** upstream packages and system defaults required to boot and manage the machine.
- **RoseOS platform:** shared libraries, session integration, compositor and shell.
- **RoseOS desktop:** launcher, settings and first-party desktop applications.
- **Optional applications:** packages that should not be required to boot the desktop.

A single package should not own unrelated configuration. Prefer standard filesystem locations and systemd conventions, and use drop-ins, presets, tmpfiles and sysusers where appropriate. Package scripts must not silently start long-running services during installation.

## Image strategy

Use the official Arch archiso toolchain as the basis for a RoseOS live image. The profile should be maintained in this repository and built with mkarchiso in a clean Arch environment.

The first image milestone is a bootable developer/live image for testing hardware discovery, networking and the graphical stack. It is not yet an automated installer. Installer UX, disk layout, encryption, bootloader, Secure Boot and recovery behavior need their own design and test plan.

## Update and release strategy

Arch is a rolling-release base. RoseOS should test its package set against a coherent upstream repository state before publishing an image. A future release pipeline should:

1. build project packages in clean Arch build environments;
2. run package and integration checks;
3. sign package artifacts and repository metadata;
4. build the ISO from a versioned profile;
5. publish checksums and image provenance.

Do not promise a tested update channel until that pipeline and repository are operational.
