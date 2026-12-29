#!/bin/sh
# Builds dist/ichr-VERSION-linux-x64.tar.gz and its checksum on Linux x86_64. Needs what build.sh needs.
set -eu
cd "$(dirname "$0")"
[ "$(uname -s)-$(uname -m)" = Linux-x86_64 ] || { echo "This package is built on Linux x86_64." >&2; exit 1; }
./build.sh
version=$(sed -n 's/^ *version: "\(.*\)"/\1/p' app/package.blood)
name="ichr-$version-linux-x64"
out="dist/$name"
rm -rf "$out"
mkdir -p "$out/.deps/lib" "$out/data" "$out/licenses"
cp ichr "$out/"
cp .deps/lib/libwgpu_native.so "$out/.deps/lib/"
cp -R fonts "$out/fonts"
cp data/std.txt "$out/data/"
cp LICENSE THIRD_PARTY_NOTICES.md "$out/"
cp licenses/* "$out/licenses/"
cp arch/ichr.desktop arch/ichr.svg linux/LIESMICH.txt linux/installieren.sh "$out/"
chmod -R u=rwX,go=rX "$out"
chmod 755 "$out/ichr" "$out/installieren.sh" "$out/.deps/lib/libwgpu_native.so"
# Same content, same archive.
tar -C dist --sort=name --owner=0 --group=0 --numeric-owner --mtime=@0 -cf - "$name" | gzip -9n > "dist/$name.tar.gz"
touch dist/SHA256SUMS.txt
(cd dist && { grep -v " $name.tar.gz\$" SHA256SUMS.txt || true; sha256sum "$name.tar.gz"; } > sums.tmp && mv sums.tmp SHA256SUMS.txt)
echo "Built dist/$name.tar.gz and dist/SHA256SUMS.txt"
