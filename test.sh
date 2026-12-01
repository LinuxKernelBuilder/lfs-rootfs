#!/usr/bin/env bash
set -euo pipefail
dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT
mkdir -p "$dir/root"/{etc,bin,sources}
echo fixture > "$dir/root/etc/lfs-release"
cp /bin/bash "$dir/root/bin/"
ln "$dir/root/bin/bash" "$dir/root/bin/sh"
touch "$dir/root/sources/exclude-me"
./run.sh "$dir/root" "$dir/base.tar.zst"
(cd "$dir" && sha256sum -c base.tar.zst.sha256)
mkdir "$dir/unpacked"
tar -C "$dir/unpacked" -xf "$dir/base.tar.zst"
test "$dir/unpacked/bin/bash" -ef "$dir/unpacked/bin/sh"
test ! -e "$dir/unpacked/sources"
if ./run.sh "$dir/root" "$dir/root/self.tar.zst"; then exit 1; fi
