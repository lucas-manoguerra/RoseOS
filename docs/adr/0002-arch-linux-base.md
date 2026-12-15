# ADR 0002: Use Arch Linux as the base distribution

- **Status:** Superseded by [ADR 0003](0003-cachyos-base.md)
- **Date:** 2026-12-14

## Context

RoseOS needs a maintainable Linux foundation that provides current kernels, system libraries and hardware support while allowing the project to focus on its own compositor, shell, applications, integration and visual identity.

Maintaining a distribution also entails package builds, dependency tracking, repository metadata, signing, image generation, installation, updates and security response. Reimplementing those systems would distract from the desktop platform.

## Decision

1. Arch Linux is the upstream base distribution for RoseOS.
2. The initial supported image target is x86_64. Other architectures are not ruled out, but are out of scope until build and hardware testing exist.
3. Use the upstream Linux kernel and standard Arch package-management tools (pacman, makepkg and PKGBUILD) as the default foundation.
4. Prefer upstream Arch repositories for system components. RoseOS-specific packages will be introduced only for software, defaults, integration or configuration maintained by this project.
5. Keep RoseOS packages separate and composable rather than creating one monolithic package.
6. A signed RoseOS pacman repository is the intended distribution mechanism for project packages when that package set is ready.
7. Use the official archiso/mkarchiso toolchain as the candidate for building live installation media.
8. Defer the installer, bootloader policy, Secure Boot policy, kernel variants and exact desktop package set to separate technical decisions and hardware testing.

## Consequences

RoseOS can reuse Arch's package ecosystem, kernel, system services and established build conventions. In exchange, it must track upstream changes, test updates, maintain its own package repository and publish reproducible image-building instructions.

The project must not imply that it is an official Arch Linux project. RoseOS branding and releases should clearly identify Arch Linux as the upstream base.

## Alternatives considered

- **Build a distribution from scratch:** rejected because it would require maintaining a much larger operating-system stack.
- **Fork another desktop distribution:** rejected because the project wants control over its own platform architecture while retaining Arch's package ecosystem.


## Update

This decision was superseded on 2026-12-14 when RoseOS selected CachyOS as its base distribution. See ADR 0003.
