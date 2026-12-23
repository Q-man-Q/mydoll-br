#!/bin/bash
set -e

DIR="$(cd "$(dirname "$0")" && pwd)"
IMG_DIR="$DIR/images"

if [ ! -f "$IMG_DIR/bzImage" ] || [ ! -f "$IMG_DIR/rootfs.ext4" ]; then
  echo "Положи скачанные из GitHub Actions bzImage и rootfs.ext4 в $IMG_DIR/"
  exit 1
fi

if [ "${1:-}" = "gui" ]; then
  DISPLAY_ARGS=(-vga std -display gtk)
  APPEND="root=/dev/vda rw console=tty0 vga=792 quiet"
else
  DISPLAY_ARGS=(-nographic)
  APPEND="root=/dev/vda rw console=ttyS0 quiet"
fi

qemu-system-x86_64 \
  -enable-kvm \
  -m 512 \
  -kernel "$IMG_DIR/bzImage" \
  -drive file="$IMG_DIR/rootfs.ext4",format=raw,if=virtio \
  -nic user,model=e1000,hostfwd=tcp::22022-:22 \
  -append "$APPEND" \
  "${DISPLAY_ARGS[@]}"
