# RoseOS Live image

RoseOS maintains its own UEFI live-image profile based on CachyOS repositories and the Archiso image-building toolchain.

## Current profile

The profile directory contains the first RoseOS Developer Live configuration, targeting the local ASUS VivoBook X512DAP/F512DA.

- UEFI boot with GRUB.
- CachyOS LTS kernel and x86-64-v3 repositories.
- AMD Radeon Vega graphics firmware/userspace.
- Realtek firmware for the RTL8821CE Wi-Fi device.
- NetworkManager, Bluetooth, PipeWire and hardware diagnostics.
- Console-first live environment. No desktop compositor, installer or disk partitioner automation yet.

The profile is intentionally small for first boot and hardware discovery. Its UEFI boot, GRUB menu, CachyOS LTS kernel, initramfs, systemd, Bash autologin shell, NetworkManager and signed CachyOS repository synchronization have been verified in QEMU/KVM. It is not an installable distribution or a graphical desktop, and it has not yet been boot-tested on the physical ASUS laptop.

## Build

The supported build environment is documented in the sandbox README. The sandbox pins a CachyOS x86-64-v3 base and isolates Cargo and ISO build output in Docker volumes.

Build the ISO from the repository root:

    tools/sandbox/build-iso.sh

The script starts a disposable builder with only the mount/chroot capabilities required by Archiso. The source tree is mounted read-only, package cache and ISO output live in Docker volumes, and no host block devices are passed through.

Do not use the full upstream CachyOS desktop profile on this laptop. The build output remains in the roseos-iso-workspace volume, which still consumes the host NVMe.

## Attribution

The profile uses the Archiso releng profile structure and follows CachyOS Live ISO kernel, repository and boot conventions. The upstream CachyOS Live ISO project is maintained separately as a technical reference:

- https://github.com/CachyOS/CachyOS-Live-ISO
- https://gitlab.archlinux.org/archlinux/archiso
- https://cachyos.org/

## QEMU validation results

The current 0.1.0 image was built as a 903 MiB ISO and booted successfully in QEMU/KVM with UEFI/OVMF. The VM uses two vCPUs, 2 GiB RAM, user-mode virtual networking and no virtual disk. Inside RoseOS:

- systemd reached the running state and systemctl --failed listed zero failed units;
- the serial developer shell autologged in as root using Bash;
- NetworkManager brought up the virtio NIC and reported connected/full;
- DNS resolved the CachyOS mirror;
- pacman-init.service completed successfully, populated the CachyOS/Arch keyrings and pacman -Sy --noconfirm synchronized all enabled CachyOS and Arch repository databases.

The VM framebuffer is black in the current GTK/QEMU setup; the serial console is the reliable interaction path. The non-fatal Kernel Core Pattern Register dependency warning remains to be investigated. Neither issue prevented the live shell or repository sync.

The image SHA-256 from this build is:

    35a7eb857de2024f24d6440e74b7b9843b48ac47671364b53e7fbbedbcd73b93

## Next validation target

Next, boot from external media on the actual ASUS laptop, after separately reviewing the target device identity and obtaining approval before writing any media. Test the physical AMDGPU/Vega graphics, Realtek RTL8821CE Wi-Fi, Bluetooth, audio, touchpad, camera, battery, NVMe detection and suspend/resume. Never pass the host NVMe or EFI partition into QEMU.
