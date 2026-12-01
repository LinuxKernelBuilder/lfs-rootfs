#!/usr/bin/env bash
set -euo pipefail
root=$(realpath "${1:?LFS root directory}")
out=$(realpath -m "${2:?new .tar.zst file}")
[[ $root != / && $out != "$root"/* && ! -e $out ]]
[[ -s $root/etc/lfs-release && -x $root/bin/bash ]]
if findmnt -rn -o TARGET | grep -F "$root/" > /dev/null; then
  echo "Unmount virtual filesystems before exporting" >&2; exit 1
fi
tmp=$(mktemp -d "$(dirname "$out")/.export.XXXXXX")
trap 'rm -rf "$tmp"' EXIT
name=$(basename "$out")
tar --numeric-owner --sort=name --one-file-system --xattrs --acls --exclude=./sources \
    --exclude=./tools --exclude=./jhalfs -cpf - -C "$root" . | zstd -T0 -6 > "$tmp/$name"
(cd "$tmp" && sha256sum -- "$name" > "$name.sha256")
mv "$tmp/$name.sha256" "$out.sha256"
mv "$tmp/$name" "$out"
