# RoseOS architecture

## Distribution base

RoseOS uses CachyOS as its upstream base distribution. CachyOS is Arch-based, but its repositories, optimized package variants and image integration must be treated as CachyOS-specific. See [CachyOS base system](cachyos-base.md) for package, system integration and image strategy.

## High-level boundaries

- **Platform services:** Linux kernel, systemd/logind, D-Bus, PipeWire, NetworkManager, polkit, portals and compatibility layers.
- **Compositor:** a dedicated Wayland compositor, planned around Smithay.
- **Shell:** a separate Wayland client for panel, dock, launcher, notifications, settings and system indicators.
- **Applications:** first-party apps consume stable domain APIs and UI contracts.
- **UI contract:** design tokens, semantic components and interaction contracts remain independent from the rendering toolkit.

## Important separation

Smithay is compositor infrastructure, not a widget toolkit. The shell is expected to run as a Wayland client and use appropriate protocols (including layer-shell where supported) for desktop surfaces.

The UI framework is intentionally undecided. A technical spike should compare candidate frameworks for rendering quality, accessibility, input, Wayland integration, packaging, maintainability and licensing before a dependency becomes foundational.

## Hardware validation

The first reference device and CachyOS test matrix are documented in [hardware/reference-device.md](../hardware/reference-device.md).
