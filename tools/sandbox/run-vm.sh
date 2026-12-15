#!/usr/bin/env bash
set -euo pipefail

mode="console"
if [[ "${1:-}" == "--gui" || "${1:-}" == "--console" ]]; then
    mode="${1#--}"
    shift
fi

if [[ $# -lt 1 ]]; then
    echo "Usage: $0 [--console|--gui] /iso-work/path/to/roseos-live.iso" >&2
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
monitor_socket="/iso-work/roseos-qemu-monitor.sock"
serial_socket="/iso-work/roseos-serial.sock"

if [[ ! -r "$ovmf_code" || ! -r "$ovmf_vars_template" ]]; then
    echo "OVMF UEFI firmware files were not found in the sandbox." >&2
    exit 1
fi

if [[ ! -f "$ovmf_vars" ]]; then
    cp "$ovmf_vars_template" "$ovmf_vars"
fi

rm -f "$monitor_socket" "$serial_socket"

common_args=(
    -name roseos-live-test
    -machine q35,accel=kvm
    -cpu host
    -smp 2
    -m 2048
    -drive "if=pflash,format=raw,unit=0,readonly=on,file=$ovmf_code"
    -drive "if=pflash,format=raw,unit=1,file=$ovmf_vars"
    -vga std
    -monitor "unix:$monitor_socket,server,nowait"
    -netdev user,id=net0
    -device virtio-net-pci,netdev=net0
    -cdrom "$iso_path"
    -boot menu=on,order=d
    -no-reboot
)

if [[ "$mode" == "gui" ]]; then
    exec qemu-system-x86_64 "${common_args[@]}" \
        -display gtk,gl=off \
        -serial "unix:$serial_socket,server=on,wait=off"
else
    echo "RoseOS Developer Live is starting in the serial console."
    echo "The guest has no virtual disk attached."
    echo "Press Ctrl+A then X to exit QEMU."
    exec qemu-system-x86_64 "${common_args[@]}" \
        -display none \
        -serial stdio
fi
