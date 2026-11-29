#!/usr/bin/env bash
set -Eeuo pipefail

# Build the Ubuntu Cinnamon live installer image using Canonical's
# livecd-rootfs tooling. Run inside an Ubuntu 26.04 environment.

readonly suite="resolute"
readonly arch="amd64"
readonly build_root="/build"
readonly output_dir="/workspace/dist"

mkdir -p "$build_root" "$output_dir"
cd "$build_root"

export ARCH="$arch"
export PROJECT="ubuntucinnamon"
export SUBPROJECT="live"
export SUITE="$suite"

echo "==> Configuring Ubuntu Cinnamon ${suite} (${arch})"
/usr/share/livecd-rootfs/live-build/auto/clean
/usr/share/livecd-rootfs/live-build/auto/config

echo "==> Building live installer image"
/usr/share/livecd-rootfs/live-build/auto/build

mapfile -t images < <(find "$build_root" -maxdepth 5 -type f -name 'livecd*.iso' -size +1G -print)
if [[ ${#images[@]} -ne 1 ]]; then
  echo "Expected exactly one generated ISO, found ${#images[@]}." >&2
  find "$build_root" -maxdepth 5 -type f -name '*.iso' -printf '%p (%s bytes)\\n' >&2 || true
  exit 1
fi

install -m 0644 "${images[0]}" "$output_dir/CarsonOS-Ubuntu-26.04.1-amd64.iso"
(
  cd "$output_dir"
  sha256sum CarsonOS-Ubuntu-26.04.1-amd64.iso > SHA256SUMS
)

echo "==> Build output:"
ls -lh "$output_dir"
cat "$output_dir/SHA256SUMS"
