# CachyOS package integration

This directory is reserved for RoseOS package recipes targeting the CachyOS base.

## Policy

- Use PKGBUILD-compatible recipes and makepkg in a clean build environment compatible with the selected CachyOS repositories.
- Declare runtime and build dependencies explicitly.
- Verify source integrity; prefer signed upstream releases or pinned source revisions.
- Keep packages small and composable: do not combine unrelated desktop services into a single package.
- Use standard filesystem paths and systemd integration conventions.
- Do not run services from package installation scripts.
- Do not package files into /usr/local.
- Keep package versions aligned with RoseOS component versions and document downstream patches.
- Do not assume CachyOS-specific pacman extensions exist on every package-management host; test packaging automation against the exact tooling used in CI and on target systems.
- Treat optimized CPU repositories as optional targets until RoseOS defines and tests a minimum supported CPU baseline.

## Planned package split

The package names and boundaries below are proposals, not published packages:

- roseos-core
- roseos-session
- roseos-compositor
- roseos-shell
- roseos-launcher
- roseos-settings (future)

No placeholder PKGBUILDs are added until their source artifacts, dependencies, install layout and service behavior are real and testable.
