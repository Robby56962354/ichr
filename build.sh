#!/bin/sh
# Builds ./ichr. On Linux it first fetches wgpu-native v29 into .deps/.
set -eu
cd "$(dirname "$0")"
PATH="$HOME/.blood/bin:$PATH"
command -v blood >/dev/null || { echo "Blood is missing. See BAUEN.en.md, step 1." >&2; exit 1; }
if [ "$(uname -s)" = Linux ]; then
  case "$(uname -m)" in
    x86_64) arch=x86_64 sum=cf614af80f23c6364a13f6569e7ae4ca7367ebf6062e3d3d6e80e205264636b4 ;;
    aarch64) arch=aarch64 sum=d763c855a15ab77d43638769514e4cb24b2ab025928160ffbd8b791b1d5a083f ;;
    *) echo "No wgpu-native build for $(uname -m)" >&2; exit 1 ;;
  esac
  cc=
  for c in clang-22 clang-21 clang-20 clang-19 clang; do
    command -v "$c" >/dev/null || continue
    major=$("$c" -dumpversion | cut -d. -f1)
    if [ "$major" -ge 19 ]; then cc=$c; break; fi
  done
  [ -n "$cc" ] || { echo "Clang 19 or newer is missing. See BAUEN.en.md, step 2." >&2; exit 1; }
  deps="$PWD/.deps"
  if [ ! -f "$deps/lib/libwgpu_native.so" ]; then
    mkdir -p "$deps"
    tmp=$(mktemp -d "$deps/tmp.XXXXXX")
    trap 'rm -rf "$tmp"' EXIT
    curl --proto '=https' --proto-redir '=https' -fsSL -o "$tmp/w.zip" "https://github.com/gfx-rs/wgpu-native/releases/download/v29.0.0.0/wgpu-linux-$arch-release.zip"
    echo "$sum  $tmp/w.zip" | sha256sum -c - >/dev/null || { echo "wgpu-native: wrong checksum" >&2; exit 1; }
    unzip -qo "$tmp/w.zip" -d "$deps"
  fi
  # Named "clang" so that Blood recognises the compiler.
  # The folder comes through the environment, so its name may hold any character.
  cat > "$deps/clang" <<'W'
#!/bin/sh
exec "$ICHR_CC" -DUI_LINUX_HAS_WGPU=1 -I"$ICHR_DEPS/include" -L"$ICHR_DEPS/lib" -Wl,-rpath,'$ORIGIN/.deps/lib' "$@"
W
  chmod +x "$deps/clang"
  export ICHR_CC="$cc" ICHR_DEPS="$deps" BLOOD_CC="$deps/clang"
fi
blood build ichr.main -o ichr
echo "Start it with: ./ichr FOLDER"
