# Arch Linux packaging

This directory is reserved for RoseOS package recipes.

## Policy

- Use standard PKGBUILD files and makepkg.
- Follow the Arch Linux package guidelines and use clean build environments.
- Declare runtime and build dependencies explicitly.
- Verify source integrity; prefer signed upstream releases or pinned source revisions.
- Keep packages small and composable: do not combine unrelated desktop services into a single package.
- Use standard filesystem paths and systemd integration conventions.
- Do not run services from package installation scripts.
- Do not package files into /usr/local.
- Keep package versions aligned with RoseOS component versions and document downstream patches.

## Planned package split

The package names and boundaries below are proposals, not published packages:

- roseos-core
- roseos-session
- roseos-compositor
- roseos-shell
- roseos-launcher
- roseos-settings (future)

No placeholder PKGBUILDs are added until their source artifacts, dependencies, install layout and service behavior are real and testable.
