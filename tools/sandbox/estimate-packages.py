#!/usr/bin/env python3
"""Estimate direct RoseOS live-profile package size from the active pacman repos."""
from __future__ import annotations

import subprocess
import sys
from pathlib import Path


def size_mib(raw: str) -> float:
    parts = raw.split()
    if not parts:
        return 0.0
    try:
        value = float(parts[0])
    except ValueError:
        return 0.0
    if len(parts) > 1 and parts[1].lower().startswith("kib"):
        return value / 1024.0
    if len(parts) > 1 and parts[1].lower().startswith("gib"):
        return value * 1024.0
    return value


def main() -> int:
    manifest = Path("/workspace/iso/profile/packages.x86_64")
    packages = [
        line.split("#", 1)[0].strip()
        for line in manifest.read_text(encoding="utf-8").splitlines()
    ]
    packages = [item for item in packages if item]
    total_download = 0.0
    total_installed = 0.0
    missing: list[str] = []
    print(f"{'REPOSITORY':20} {'PACKAGE':27} {'DOWNLOAD':>10} {'INSTALLED':>10}")
    for package in packages:
        result = subprocess.run(
            ["pacman", "-Si", package],
            capture_output=True,
            text=True,
            check=False,
        )
        if result.returncode != 0:
            missing.append(package)
            continue
        values: dict[str, str] = {}
        for line in result.stdout.splitlines():
            if ":" not in line:
                continue
            key, value = line.split(":", 1)
            if key.strip() in {"Repository", "Name", "Download Size", "Installed Size"}:
                values[key.strip()] = value.strip()
        download = size_mib(values.get("Download Size", "0"))
        installed = size_mib(values.get("Installed Size", "0"))
        total_download += download
        total_installed += installed
        print(
            f"{values.get('Repository', '?'):20} "
            f"{package:27} {download:8.1f} MiB {installed:8.1f} MiB"
        )
    print(f"Direct packages: {total_download:.1f} MiB download; {total_installed:.1f} MiB installed")
    print(f"Missing packages: {', '.join(missing) if missing else 'none'}")
    return 1 if missing else 0


if __name__ == "__main__":
    sys.exit(main())
