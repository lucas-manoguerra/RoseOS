# RoseOS CachyOS sandbox

This is the isolated development and VM-test environment for the first RoseOS hardware target.

## What it provides

- A pinned CachyOS x86-64-v3 container base.
- Rust, Cargo, rustfmt and Clippy (provided by the CachyOS Rust package).
- ArchISO, mkinitcpio-archiso, GRUB and squashfs-tools for future live-image work.
- QEMU x86_64, GTK display support and qemu-img.
- Optional KVM acceleration through /dev/kvm.
- A read-only bind mount for the RoseOS source tree.
- Separate Docker volumes for Cargo build output and ISO build work.

The container is deliberately limited to two CPU cores and 3 GiB RAM. It is not privileged and does not receive the host's internal block devices. For a graphical QEMU window it connects to the host Wayland socket.

## Build the image

From the repository root:

    docker build -f tools/sandbox/Containerfile -t roseos/cachyos-sandbox:0.1 .

## Create persistent work volumes

    docker volume create roseos-cargo-target
    docker volume create roseos-iso-workspace

## Start the sandbox

Run this from the repository root on the local development laptop:

    docker run -d \
      --name roseos-cachyos-sandbox \
      --init \
      --network bridge \
      --memory 3g \
      --cpus 2 \
      --pids-limit 512 \
      --device /dev/kvm \
      --group-add "$(stat -c '%g' /dev/kvm)" \
      --mount "type=bind,src=$PWD,dst=/workspace,readonly" \
      --mount type=volume,src=roseos-cargo-target,dst=/build-target \
      --mount type=volume,src=roseos-iso-workspace,dst=/iso-work \
      --mount type=bind,src=/run/user/1000/wayland-0,dst=/run/user/1000/wayland-0 \
      -e WAYLAND_DISPLAY=wayland-0 \
      roseos/cachyos-sandbox:0.1

The container uses UID 1000 to match the local desktop session. If the local user ID or Wayland socket path differs, adjust the run command accordingly.

## Use the environment

Check the toolchain:

    docker exec roseos-cachyos-sandbox bash -lc '
      cat /etc/os-release
      rustc --version
      cargo --version
      qemu-system-x86_64 --version
      pacman -Q archiso mkinitcpio-archiso
    '

Run the Rust checks:

    docker exec roseos-cachyos-sandbox bash -lc '
      cargo fmt --all -- --check
      cargo clippy --workspace --all-targets -- -D warnings
      cargo test --workspace
    '

Cargo output is stored in the roseos-cargo-target volume, not in the source tree.

## QEMU/KVM

A VM can run inside this container using KVM acceleration. The default mode is the interactive serial console, appropriate for the current console-first image:

    docker exec -i roseos-cachyos-sandbox /workspace/tools/sandbox/run-vm.sh /iso-work/roseos-out/roseos-0.1.0-x86_64.iso

The script uses UEFI/OVMF, 2 virtual CPUs, 2 GiB RAM, standard VGA, user-mode networking and QEMU/KVM. It does not attach a virtual hard disk by default, so the guest cannot install to or modify the host's internal NVMe.

For a GTK window, use GUI mode:

    docker exec -it roseos-cachyos-sandbox /workspace/tools/sandbox/run-vm.sh --gui /iso-work/roseos-out/roseos-0.1.0-x86_64.iso

GUI mode exposes a QEMU monitor socket at /iso-work/roseos-qemu-monitor.sock and a bidirectional serial socket at /iso-work/roseos-serial.sock. Connect to the serial console from another terminal with:

    docker exec -it roseos-cachyos-sandbox python /workspace/tools/sandbox/serial-console.py

The GTK framebuffer is currently black in this host/VM combination; direct serial mode has been verified. The VM validates boot, kernel, initramfs, systemd, virtual networking and package repository sync. It does not validate the laptop's physical Wi-Fi, battery, suspend or AMD GPU driver. For future installer tests, create a separate disposable qcow2 disk under /iso-work and attach only that file.

## ISO build storage

All ISO build files must be placed under /iso-work, backed by the roseos-iso-workspace Docker volume. Before starting a full image build, inspect free host disk space and estimate the profile's package cache, working tree, squashfs and ISO output size. This reference laptop currently has limited RAM and a small internal NVMe, so do not use RAM-backed ISO build mode and do not build into the Ubuntu root filesystem.

## Safety boundaries

- RoseOS source is mounted read-only.
- Cargo build output and ISO work are in separate Docker volumes.
- The container has no privileged mode and no host block-device mounts.
- QEMU guests must use disposable virtual disks.
- Never pass /dev/nvme0n1, a host partition, or the host EFI system partition into a guest.
- Do not flash an ISO to physical media or install to the laptop without explicit approval.

## Build the first RoseOS live ISO

The Archiso builder needs to mount proc, sysfs and dev inside its chroot. The everyday development container intentionally does not have this capability. Use the separate, disposable builder instead:

    tools/sandbox/build-iso.sh

The builder receives only the mount/chroot capabilities required by Archiso, plus an isolated source read-only mount and two Docker volumes. It does not receive host block devices and is not run in privileged mode. The required seccomp/AppArmor relaxation is confined to this short-lived build container.

The completed image and SHA-256 checksum remain under /iso-work/roseos-out in the roseos-iso-workspace volume. They are not written into the Ubuntu source tree or internal disk partitions. The current 0.1.0 image booted successfully in QEMU/KVM; see the live-image validation notes in iso/README.md.

Connect to the live serial terminal (the image provides a root autologin on ttyS0 for this developer-only live session):

    docker exec -it roseos-cachyos-sandbox python /workspace/tools/sandbox/serial-console.py

Press Ctrl+] to disconnect from the serial console without stopping the VM.
