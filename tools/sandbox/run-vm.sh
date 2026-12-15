#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 1 ]]; then
    echo "Usage: $0 /iso-work/path/to/roseos-live.iso" >&2
    exit 2
fi

iso_path="$1"
if [[ ! -f "$iso_path" ]]; then
    echo "ISO not found: $iso_path" >&2
    exit 1
fi

ovmf_code="/usr/share/edk2/x64/OVMF_CODE.4m.fd"
ovmf_vars_template="/usr/share/edk2/x64/OVMF_VARS.4m.fd"
ovmf_vars="/iso-work/roseos-ovmf-vars.4m.fd"

if [[ ! -r "$ovmf_code" || ! -r "$ovmf_vars_template" ]]; then
    echo "OVMF UEFI firmware files were not found in the sandbox." >&2
    exit 1
fi

if [[ ! -f "$ovmf_vars" ]]; then
    cp "$ovmf_vars_template" "$ovmf_vars"
fi

exec qemu-system-x86_64 \
    -name roseos-live-test \
    -machine q35,accel=kvm \
    -cpu host \
    -smp 2 \
    -m 2048 \
    -drive "if=pflash,format=raw,unit=0,readonly=on,file=$ovmf_code" \
    -drive "if=pflash,format=raw,unit=1,file=$ovmf_vars" \
    -device virtio-vga \
    -display gtk,gl=off \
    -netdev user,id=net0 \
    -device virtio-net-pci,netdev=net0 \
    -cdrom "$iso_path" \
    -boot menu=on,order=d \
    -no-reboot
