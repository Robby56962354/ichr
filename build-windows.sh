#!/bin/sh
# Builds dist/ichr-VERSION-windows-x64.zip and its checksum on Linux. Needs clang 19, lld, llvm, mingw-w64, python3 and zip.
set -eu
cd "$(dirname "$0")"
PATH="$HOME/.blood/bin:$PATH"
command -v blood >/dev/null || { echo "Blood is missing. See BAUEN.en.md, step 1." >&2; exit 1; }
[ -f /usr/x86_64-w64-mingw32/lib/crt2.o ] || { echo "mingw-w64 is missing. See BAUEN.en.md, Windows package." >&2; exit 1; }
find_tool() {
  for t in "$1-22" "$1-21" "$1-20" "$1-19" "$1"; do
    if command -v "$t" >/dev/null; then echo "$t"; return; fi
  done
  echo "$1 is missing. See BAUEN.en.md, Windows package." >&2
  exit 1
}
ICHR_CLANG=$(find_tool clang)
rc=$(find_tool llvm-rc)
ICHR_DEPS="$PWD/.deps/windows"
export ICHR_CLANG ICHR_DEPS
mkdir -p "$ICHR_DEPS" dist
if [ ! -f "$ICHR_DEPS/directx/LICENSE" ]; then
  rm -rf "$ICHR_DEPS/directx"
  mkdir "$ICHR_DEPS/directx"
  tmp=$(mktemp -d "$ICHR_DEPS/tmp.XXXXXX")
  trap 'rm -rf "$tmp"' EXIT
  tar="$tmp/directx.tar.gz"
  curl --proto '=https' --proto-redir '=https' -fsSL -o "$tar" https://codeload.github.com/microsoft/DirectX-Headers/tar.gz/refs/tags/v1.614.1
  echo "344eb454c979ea68d8255d82c818bf7daf01f5109d26ac104f9911d18fae3b21  $tar" | sha256sum -c - >/dev/null || { echo "DirectX-Headers: wrong checksum" >&2; exit 1; }
  tar -xzf "$tar" -C "$ICHR_DEPS/directx" --strip-components=1
fi
"$ICHR_CLANG" --target=x86_64-w64-windows-gnu -c windows/shim.c -o "$ICHR_DEPS/shim.o"
(cd windows && "$rc" /FO "$ICHR_DEPS/ichr.res" ichr.rc >/dev/null)
version=$(sed -n 's/^ *version: "\(.*\)"/\1/p' app/package.blood)
out="dist/Ichr"
rm -rf "$out"
mkdir -p "$out/data" "$out/licenses"
# ichr.exe opens without a console window; ichr.com is the same program for use inside a terminal, where Windows prefers it.
ICHR_SUBSYSTEM=windows BLOOD_CC="$PWD/windows/clang" blood build ichr.main --target x86_64-pc-windows-msvc -o "$out/ichr.exe"
ICHR_SUBSYSTEM=console BLOOD_CC="$PWD/windows/clang" blood build ichr.main --target x86_64-pc-windows-msvc -o "$out/ichr-console.exe"
mv "$out/ichr-console.exe" "$out/ichr.com"
cp -R fonts "$out/fonts"
cp data/std.txt "$out/data/"
cp LICENSE THIRD_PARTY_NOTICES.md "$out/"
cp licenses/* "$out/licenses/"
cp "$ICHR_DEPS/directx/LICENSE" "$out/licenses/DirectX-Headers-LICENSE.txt"
cp windows/mingw-w64-LICENSE.txt "$out/licenses/"
cp windows/LIESMICH.txt "$out/"
zip="ichr-$version-windows-x64.zip"
rm -f "dist/$zip"
(cd dist && zip -qrX "$zip" Ichr && sha256sum "$zip" > SHA256SUMS.txt)
echo "Built dist/$zip and dist/SHA256SUMS.txt"
