#!/usr/bin/env bash
# RoseOS first hardware bring-up profile, based on Archiso conventions.
iso_name="roseos"
iso_label="ROSEOS_202612"
iso_publisher="RoseOS Project <https://github.com/lucas-manoguerra/RoseOS>"
iso_application="RoseOS Developer Live"
iso_version="0.1.0"
install_dir="roseos"
arch="x86_64"
bootmodes=('uefi.grub')
pacman_conf="pacman.conf"
airootfs_image_type="squashfs"
airootfs_image_tool_options=('-comp' 'zstd' '-Xcompression-level' '3')
file_permissions=(
  ["/etc/shadow"]="0:0:400"
  ["/root"]="0:0:750"
  ["/root/.automated_script.sh"]="0:0:755"
  ["/root/.gnupg"]="0:0:700"
)
