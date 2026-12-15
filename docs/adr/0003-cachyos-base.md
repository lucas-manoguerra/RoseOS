# ADR 0003: Use CachyOS as the base distribution

- **Status:** Accepted
- **Date:** 2026-12-14
- **Supersedes:** [ADR 0002](0002-arch-linux-base.md)

## Context

RoseOS needs a maintainable Linux foundation while retaining control over its own compositor, shell, applications, integration and visual identity. CachyOS is an Arch Linux-based distribution with its own package repositories, performance-oriented builds and system integration.

The project should build on CachyOS rather than treat plain Arch Linux as the complete upstream base. RoseOS must still own its desktop experience and must not present itself as an official CachyOS project.

## Decision

1. CachyOS is the selected upstream distribution base for RoseOS.
2. Use CachyOS repositories and system integration as the baseline, together with compatible Arch package formats and upstream packages where appropriate.
3. Keep RoseOS-owned packages separate and composable. Use PKGBUILD/makepkg-compatible recipes and a future signed RoseOS package repository.
4. Track CachyOS package and repository changes as part of RoseOS integration and release testing.
5. Treat CPU-optimized repository tiers as an explicit compatibility decision. Do not require x86-64-v3, x86-64-v4 or vendor-specific instruction sets for the default RoseOS image until a supported CPU floor has been selected and validated. Preserve a broadly compatible baseline.
6. Evaluate whether to depend on CachyOS's pacman fork or use a compatible upstream package-manager path before scripting package-management behavior. Do not assume every CachyOS-specific pacman extension exists in upstream pacman.
7. Use the CachyOS Live ISO build project as the primary reference for ISO integration. RoseOS will maintain its own profile, package selection, configuration and branding; reuse or adapt upstream scripts only after reviewing their license and maintenance implications.
8. Defer kernel variant, installer, bootloader, Secure Boot, filesystem/encryption defaults and exact hardware support matrix to dedicated decisions and testing.

## Consequences

RoseOS inherits a more opinionated upstream base, including CachyOS repositories and their package lifecycle. It must test against CachyOS updates and maintain a clear compatibility boundary between upstream packages and RoseOS packages.

The project can reuse CachyOS's work on optimized kernels and packages without making a specific CPU optimization mandatory for all devices. It must clearly identify its CachyOS lineage and respect upstream licenses and trademarks.

## Alternatives considered

- **Plain Arch Linux:** superseded as the chosen base because the project has selected CachyOS's distribution integration and package set.
- **Build a distribution from scratch:** rejected because it would require maintaining a much larger operating-system stack.
- **Fork the CachyOS desktop as-is:** rejected because RoseOS intends to build and maintain its own compositor, shell and cohesive desktop experience.
