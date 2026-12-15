# RoseOS first hardware bring-up plan

- **Target:** ASUS VivoBook X512DAP/F512DA.
- **Base:** CachyOS, x86-64-v3 package tier.
- **Status:** Planning and host inventory complete; CachyOS boot test pending.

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

The current Ubuntu host has 9.2 GiB of visible RAM and approximately 22 GB free on its 119.2 GB NVMe. That free space is tight for a full desktop ISO build. First estimate the chosen profile's build/output footprint; prefer a separate build disk rather than risk filling the Ubuntu system partition.

CachyOS's Live ISO build script only uses its RAM-backed build directory when requested on systems with more than 23 GB RAM. This laptop does not meet that threshold. Use disk-backed build storage on a separate drive.

KVM is available in the host kernel, but QEMU and virt-manager were not found during inventory. The first hardware validation should be a live boot on the real laptop; do not alter the installed Ubuntu partitions or bootloader. A VM can be added later for repeatable smoke tests once a suitable hypervisor is installed and storage is available.

## Test order

1. Build and verify the RoseOS/CachyOS live image without touching the internal disk.
2. Boot the image in UEFI mode from external media.
3. Confirm CPU baseline, NVMe visibility, amdgpu, panel resolution and brightness.
4. Confirm Wi-Fi, Bluetooth, audio, touchpad, webcam and battery reporting.
5. Test suspend/resume, lid close/open and shutdown.
6. Record logs and known issues before enabling the graphical shell by default.

## Safety rules

- Keep Ubuntu as the local development host during the initial bring-up.
- Do not install to, repartition, format or write an image to the internal NVMe.
- Do not change UEFI/Secure Boot settings as part of initial testing.
- Only use external test media after verifying its device identity and obtaining explicit approval before writing it.
- Do not declare hardware support based on PCI enumeration alone; test the actual user-visible function.

## Upstream references

- [CachyOS requirements and x86-64 microarchitecture support](https://wiki.cachyos.org/installation/installation_prepare/)
- [CachyOS optimized repositories](https://wiki.cachyos.org/features/optimized_repos/)
- [CachyOS Live ISO build project](https://github.com/CachyOS/CachyOS-Live-ISO)
