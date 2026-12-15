# RoseOS hardware reference: ASUS VivoBook X512DAP/F512DA

- **Status:** Initial inventory captured; CachyOS live testing pending.
- **Inventory date:** 2026-12-14
- **Role:** First local development and hardware-validation target.
- **Important:** This is one reference device, not yet the minimum hardware specification for all RoseOS releases.

## Device inventory

| Component | Detected hardware | Notes |
| --- | --- | --- |
| Laptop | ASUSTeK VivoBook X512DAP/F512DA | DMI model reported by firmware. |
| Firmware | ASUS X512DAP.305, dated 2021-10-08 | UEFI boot observed. Secure Boot is disabled; firmware reports Setup Mode. |
| CPU | AMD Ryzen 3 3250U | 2 cores / 4 threads; AMD-V available. |
| CPU ABI | x86-64-v3 | Confirmed with the system dynamic-linker capability check. x86-64-v4 was not reported. |
| GPU | AMD Radeon Vega integrated graphics, PCI ID 1002:15d8 | Kernel driver currently bound: amdgpu. Shared-memory APU; do not assume discrete VRAM. |
| Memory | 9.2 GiB visible to Linux | Physical module layout, speed and upgrade ceiling are not yet confirmed. |
| Swap | 4 GiB configured by the current host OS | Not a hardware capacity measurement. |
| Primary storage | FORESEE P900F128GH NVMe, 119.2 GB reported by lsblk | Linux root partition is 116 GB; 22 GB free at inventory time. |
| Wi-Fi | Realtek RTL8821CE, PCI ID 10ec:c821 | Current kernel driver: rtw88_8821ce. 802.11ac. |
| Bluetooth | IMC Networks USB radio, ID 13d3:3530 | Enumerated by USB. Pairing and suspend/resume still need testing. |
| Audio | AMD Raven/Raven2 audio controllers and ACP3x audio coprocessor | Current drivers include snd_hda_intel and snd_pci_acp3x. |
| Webcam | IMC Networks USB2.0 HD UVC webcam, ID 13d3:56dd | Enumerated by USB; video capture needs testing. |
| Fingerprint reader | ELAN USB device, ID 04f3:0903 | Enumerated; Linux userspace support is unverified. |
| Card reader | Realtek RTS5129, USB ID 0bda:0129 | Enumerated; media read test pending. |

## CPU compatibility

The host reports these relevant instruction flags: AVX, AVX2, FMA, F16C, BMI1, BMI2, ABM/LZCNT, MOVBE, POPCNT, SSE4.1 and SSE4.2. The dynamic linker independently reports x86-64-v3 as supported.

This machine can therefore be used to validate the CachyOS x86-64-v3 package tier. It is not an x86-64-v4 reference device. This does not mean RoseOS application binaries should be compiled with target-cpu=native: doing so would tie the binaries to the build machine. The project must decide its published binary baseline separately from the base distribution's package ABI.

## Development-host constraints

The host currently runs Ubuntu 26.04.1 LTS, kernel 7.0.0-48-generic. The hardware inventory is not yet a CachyOS test result.

At inventory time, only 22 GB was free on the system NVMe. Do not begin a full ISO build on the system partition until enough safe workspace is available or a separate build disk is attached. The CachyOS Live ISO build script's optional RAM-backed build mode is intended for systems with more than 23 GB RAM; this device has 9.2 GiB visible to Linux, so use disk-backed build storage.

The 2-core / 4-thread CPU and 9.2 GiB RAM are sufficient for the current small Rust workspace, but should be treated as constrained when compiling a full desktop stack. Start with limited build parallelism (for example, two Cargo jobs) and adjust from measured peak memory use.

## RoseOS validation checklist

| Area | Test required on CachyOS/RoseOS |
| --- | --- |
| UEFI boot | Boot live media and verify firmware sees the NVMe and EFI system partition. |
| CPU and repositories | Verify x86-64-v3 repository selection and package installation. |
| Graphics | Confirm amdgpu loads, native panel mode, display brightness, suspend/resume and Vulkan/OpenGL acceleration. |
| Wi-Fi | Confirm RTL8821CE connects, reconnects after sleep and sustains traffic. |
| Bluetooth | Pair a device and test reconnect after suspend/resume. |
| Audio | Test speakers, headphone output, microphone input and volume controls. |
| Input | Verify keyboard, touchpad gestures, function keys and fingerprint-reader behavior. |
| Webcam | Open a capture stream and verify camera privacy/indicator behavior. |
| Card reader | Read and safely eject a test SD card. |
| Power | Test battery reporting, lid close/open, suspend, resume and shutdown. |
| Storage | Verify NVMe detection, SMART reporting and expected throughput. |

## Information still to collect

- Physical memory module count, capacity per slot, type, speed and upgrade limit.
- Panel resolution, refresh rate and backlight control.
- NVMe SMART health and temperature.
- Touchpad model and exact input capabilities.
- Successful CachyOS live boot and device-by-device test results.

No firmware settings, partitions, boot entries, packages or existing OS files were changed during this inventory.
