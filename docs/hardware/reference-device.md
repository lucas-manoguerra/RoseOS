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
| CPU ABI | x86-64-v3 | Dynamic linker reports x86-64-v3 as supported; x86-64-v4 is not reported as supported. |
| GPU | AMD Radeon Vega 3 Graphics, PCI ID 1002:15d8 | Kernel driver currently bound: amdgpu. OpenGL direct rendering and acceleration verified on Ubuntu with Mesa 26.2.4. Shared-memory APU; do not assume discrete VRAM. |
| Memory | 9.2 GiB visible to Linux | Physical module layout, speed and upgrade ceiling are not yet confirmed. About 3.5 GiB was available during the second inventory. |
| Swap | 4 GiB configured by the current host OS | Not a hardware capacity measurement. |
| Primary storage | FORESEE P900F128GH NVMe, 119.2 GB reported by lsblk | Linux root partition is 116 GB; 22 GB free at inventory time. Avoid placing a full ISO build workspace here without first freeing space or adding external storage. |
| Wi-Fi | Realtek RTL8821CE, PCI ID 10ec:c821 | Current kernel driver: rtw88_8821ce. 802.11ac. |
| Bluetooth | IMC Networks USB radio, ID 13d3:3530 | Enumerated by USB. Pairing and suspend/resume still need testing. |
| Audio | AMD Raven/Raven2 audio controllers and ACP3x audio coprocessor | Current drivers include snd_hda_intel and snd_pci_acp3x. |
| Webcam | IMC Networks USB2.0 HD UVC webcam, ID 13d3:56dd | Enumerated by USB; video capture needs testing. |
| Fingerprint reader | ELAN USB device, ID 04f3:0903 | Enumerated; Linux userspace support is unverified. |
| Card reader | Realtek RTS5129, USB ID 0bda:0129 | Enumerated; media read test pending. |
| Touchpad | ELAN1300:00, device ID 04F3:3087 | Present as an I2C touchpad input device; gestures and suspend/resume need testing. |
| Display panel | BOE, product code 0x0903 | 1920x1080 at approximately 60 Hz; EDID reports 34 x 19 cm. |

## CPU compatibility

The host reports these relevant instruction flags: AVX, AVX2, FMA, F16C, BMI1, BMI2, ABM/LZCNT, MOVBE, POPCNT, SSE4.1 and SSE4.2. The dynamic linker independently reports x86-64-v3 as supported.

This machine can therefore be used to validate the CachyOS x86-64-v3 package tier. It is not an x86-64-v4 reference device. This does not mean RoseOS application binaries should be compiled with target-cpu=native: doing so would tie the binaries to the build machine. The project must decide its published binary baseline separately from the base distribution's package ABI.

## Development-host constraints

The host currently runs Ubuntu 26.04.1 LTS, kernel 7.0.0-48-generic. The hardware inventory is not yet a CachyOS test result.

At inventory time, only 22 GB was free on the system NVMe. This is a tight workspace for a full live-image build: measure the selected profile's actual build and output footprint before starting, and prefer a separate build disk so the Ubuntu system partition is not filled. The CachyOS Live ISO build script only switches to its optional RAM-backed build directory when explicitly requested and the machine has more than 23 GB RAM; this device has 9.2 GiB visible to Linux, so that mode is unavailable. Use disk-backed build storage on a separate drive.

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

## Additional host observations

- Current host OS: Ubuntu 26.04.1 LTS, kernel 7.0.0-48-generic. These are not CachyOS test results.
- OpenGL renderer on the host: AMD Radeon Vega 3 Graphics (radeonsi, Raven2); direct rendering and acceleration reported as enabled. Mesa version: 26.2.4.
- Battery: ASUS BAT0, 37.13 Wh design energy, 24.798 Wh full-charge energy, approximately 66.8% of design capacity, 723 reported cycles. This is the host's current battery telemetry and may vary.
- Virtualization: AMD-V and KVM kernel modules/device are present; QEMU and virt-manager were not found in PATH during inventory. Docker is installed.
- Secure Boot: disabled; firmware reported Setup Mode.

## Information still to collect

- Physical memory module count, capacity per slot, type, speed and upgrade limit (firmware tables were not readable without elevated permission).
- Backlight control and brightness hotkey behavior.
- NVMe SMART health and temperature.
- Touchpad model and exact input capabilities.
- Successful CachyOS live boot and device-by-device test results.

## Upstream references

- [CachyOS system requirements and x86-64 support](https://wiki.cachyos.org/installation/installation_prepare/)
- [CachyOS optimized repositories](https://wiki.cachyos.org/features/optimized_repos/)
- [CachyOS Live ISO build script](https://github.com/CachyOS/CachyOS-Live-ISO/blob/master/buildiso.sh)

No firmware settings, partitions, boot entries, packages or existing OS files were changed during this inventory.
