# RoseOS first hardware bring-up plan

- **Target:** ASUS VivoBook X512DAP/F512DA.
- **Base:** CachyOS, x86-64-v3 package tier.
- **Status:** Host inventory and CachyOS developer sandbox complete; QEMU/KVM smoke test passed; live-ISO boot pending.

## Goal

Make the first RoseOS developer/live image boot and run reliably on the local ASUS reference laptop before broadening the hardware matrix. Do not use this device as the only definition of RoseOS's eventual minimum requirements.

## Hardware-specific starting points

| Subsystem | First implementation choice | Acceptance test |
| --- | --- | --- |
| CPU | CachyOS x86-64-v3 compatible package set | Boot and run the live system; verify package architecture and no illegal-instruction failures. |
| Kernel | Start with the standard CachyOS kernel option; retain a tested fallback before changing defaults | Boot, detect all devices, suspend and resume. |
| GPU | AMDGPU kernel driver, Mesa userspace | Native 1920x1080 panel mode, accelerated rendering, brightness control, external display if available. |
| Wi-Fi | RTL8821CE / rtw88_8821ce in-kernel driver path | Connect, reconnect, sustained transfer and reconnect after sleep. |
| Bluetooth | IMC USB radio | Pair, audio/device connection and reconnect after sleep. |
| Audio | AMD HDA and ACP3x device path with PipeWire | Speakers, headphones, microphone and volume controls. |
| Input | ELAN I2C touchpad, ASUS hotkeys, AT keyboard | Pointer, multitouch gestures, function keys, lid and power buttons. |
| Power | systemd/logind and kernel ACPI interfaces | Battery reporting, lid close, suspend, resume and shutdown. |
| Storage | NVMe driver and standard partition discovery | Detect the FORESEE NVMe and read SMART telemetry. Do not format the internal disk. |
| Camera and peripherals | UVC webcam, ELAN fingerprint reader, RTS5129 card reader | Verify enumeration and userspace support separately. |

## Build and test constraints

The current Ubuntu host has 9.2 GiB of visible RAM and approximately 17 GB free on its 119.2 GB NVMe after creating the development sandbox. That space is tight for a full desktop ISO build. First estimate the chosen profile's build/output footprint; do not start the full CachyOS desktop profile. ISO work is isolated in the roseos-iso-workspace Docker volume, but that volume still consumes the same physical NVMe.

CachyOS's Live ISO build script only uses its RAM-backed build directory when requested on systems with more than 23 GB RAM. This laptop does not meet that threshold. Use disk-backed build storage on a separate drive.

A pinned CachyOS Docker sandbox now provides Rust, ArchISO and QEMU. The RoseOS workspace is mounted read-only, Cargo output and ISO work live in separate Docker volumes, and the container is limited to 2 CPUs and 3 GiB RAM. The host's /dev/kvm is available inside the container; a QEMU/KVM start-stop smoke test passed. The GTK/Wayland VM launcher is prepared, but no ISO has been booted yet. VM tests will check boot and virtual hardware before a later physical live-USB test on the ASUS.

## Test order

1. Create a small RoseOS live profile tailored to the ASUS reference device.
2. Estimate package, work-directory, squashfs and ISO sizes before starting the build.
3. Build the image in the roseos-iso-workspace volume.
4. Boot it in QEMU/KVM with UEFI/OVMF and a disposable or absent virtual disk.
5. Confirm boot, kernel, initramfs, live session and virtual networking.
6. Only after the VM boot passes, plan a separate physical USB test to validate the actual AMD GPU, Realtek Wi-Fi, audio, touchpad, camera, battery and suspend/resume.

## Safety rules

- Keep Ubuntu as the local development host during the initial bring-up.
- Do not install to, repartition, format or write an image to the internal NVMe.
- QEMU guests must not be given the host NVMe or EFI partition; use only disposable qcow2 images.
- Do not change UEFI/Secure Boot settings as part of initial testing.
- Only use external test media after verifying its device identity and obtaining explicit approval before writing it.
- Do not declare hardware support based on PCI enumeration alone; test the actual user-visible function.

## Upstream references

- [CachyOS requirements and x86-64 microarchitecture support](https://wiki.cachyos.org/installation/installation_prepare/)
- [CachyOS optimized repositories](https://wiki.cachyos.org/features/optimized_repos/)
- [CachyOS Live ISO build project](https://github.com/CachyOS/CachyOS-Live-ISO)
