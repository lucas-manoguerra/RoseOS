# RoseOS

**A Rust-first Linux distribution with a premium, cohesive desktop experience.**

RoseOS is a public development project exploring a complete CachyOS-based desktop operating system: a Wayland compositor built with Smithay, a purpose-designed shell, and a carefully integrated system experience.

## Project principles

- **Rust-first:** new core components are primarily written in Rust.
- **Wayland-native:** Wayland is the foundation of the graphical session.
- **Own the experience:** compositor, shell, design language, and system integration are developed as a coherent platform.
- **Reuse proven infrastructure:** Linux kernel, systemd/logind, D-Bus, PipeWire, NetworkManager, polkit, XWayland and portals are preferred over reinventing mature system services.
- **Toolkit independence:** domain logic and UI contracts should not be coupled prematurely to a single UI framework.
- **Open development:** architecture decisions and project milestones are documented in the repository.

## Current status

RoseOS has a CachyOS-based Developer Live 0.1.0 image. UEFI/GRUB boot, the CachyOS LTS kernel, systemd, a serial root shell, NetworkManager and signed CachyOS repository synchronization have been verified in QEMU/KVM. The first target is the local ASUS VivoBook X512DAP/F512DA. RoseOS is not yet an installable distribution or a graphical desktop; physical hardware validation, the compositor and shell are still under development.

## Workspace

| Component | Responsibility |
| --- | --- |
| `os-core` | Shared domain types and platform concepts |
| `os-ui-contract` | Toolkit-independent design tokens and UI contracts |
| `os-session` | Session lifecycle and orchestration |
| `os-compositor` | Future Smithay-based Wayland compositor |
| `os-shell` | Desktop shell process and surfaces |
| `os-launcher` | Initial launcher application |

## Development

Requirements: stable Rust toolchain with Cargo, rustfmt and Clippy.

```sh
cargo fmt --all --check
cargo clippy --workspace --all-targets -- -D warnings
cargo test --workspace
```

## Architecture

See [Architecture](docs/architecture/README.md), [CachyOS base design](docs/architecture/cachyos-base.md), [ADR 0001](docs/adr/0001-platform-architecture.md), [ADR 0002 (superseded)](docs/adr/0002-arch-linux-base.md) and [ADR 0003](docs/adr/0003-cachyos-base.md).

## Hardware reference

The first local validation target and bring-up checklist are documented in [Hardware reference: ASUS VivoBook X512DAP/F512DA](docs/hardware/reference-device.md) and [first hardware bring-up plan](docs/hardware/bring-up-plan.md). This is a test device, not the final minimum system requirement.

## Development sandbox

A pinned CachyOS x86-64-v3 Docker environment with Rust, ArchISO and QEMU/KVM is defined in [tools/sandbox](tools/sandbox/README.md). It keeps source read-only and separates build output and ISO work into Docker volumes. The first live profile and build instructions are in [iso](iso/README.md).

## Contributing

The project is in its foundation phase. Start with architecture discussions and small, focused changes. Proposed changes should explain their motivation, alternatives, and impact on the user experience.

## License

The project license has not yet been selected. Until a license is added, do not assume the source is available under an open-source license merely because this repository is public.
