#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
IMAGE="roseos/cachyos-sandbox:0.1"

if ! docker image inspect "$IMAGE" >/dev/null 2>&1; then
    echo "Missing builder image: $IMAGE" >&2
    echo "Build it with: docker build -f tools/sandbox/Containerfile -t $IMAGE ." >&2
    exit 1
fi

docker volume create roseos-iso-workspace >/dev/null
docker volume create roseos-pacman-cache >/dev/null

echo "Building RoseOS Developer Live ISO in an isolated builder..."
echo "Source: read-only bind mount"
echo "Output: Docker volume roseos-iso-workspace"
echo "No host block devices are passed to the builder."

docker run --rm \
    --user 0:0 \
    --cap-add SYS_ADMIN \
    --cap-add SYS_CHROOT \
    --cap-add MKNOD \
    --security-opt seccomp=unconfined \
    --security-opt apparmor=unconfined \
    --memory 3g \
    --cpus 2 \
    --pids-limit 1024 \
    --network bridge \
    --mount "type=bind,src=$ROOT,dst=/workspace,readonly" \
    --mount type=volume,src=roseos-iso-workspace,dst=/iso-work \
    --mount type=volume,src=roseos-pacman-cache,dst=/var/cache/pacman/pkg \
    --entrypoint bash \
    "$IMAGE" \
    -lc '
      set -euo pipefail
      rm -rf /iso-work/roseos-work /iso-work/roseos-out
      mkdir -p /iso-work/roseos-work /iso-work/roseos-out
      mkarchiso -v -w /iso-work/roseos-work -o /iso-work/roseos-out /workspace/iso/profile
      cd /iso-work/roseos-out
      sha256sum roseos-0.1.0-x86_64.iso
      ls -lh roseos-0.1.0-x86_64.iso
    '

echo
echo "ISO remains in Docker volume: roseos-iso-workspace"
echo "Inspect it with:"
echo "  docker run --rm -v roseos-iso-workspace:/iso-work:ro --entrypoint bash $IMAGE -lc 'ls -lh /iso-work/roseos-out'"
