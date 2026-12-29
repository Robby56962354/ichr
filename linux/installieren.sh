#!/bin/sh
# Richtet Ichr für den angemeldeten Benutzer ein, ohne sudo. Mit --entfernen verschwindet es wieder.
set -eu
[ "$(id -u)" != 0 ] || { echo "Bitte ohne sudo starten." >&2; exit 1; }
here=$(cd "$(dirname "$0")" && pwd -P)
app="$HOME/.local/lib/ichr"
link="$HOME/.local/bin/ichr"
share="${XDG_DATA_HOME:-$HOME/.local/share}"
entry="$share/applications/ichr.desktop"
icon="$share/icons/hicolor/scalable/apps/ichr.svg"
if [ -e "$link" ] || [ -L "$link" ]; then
  [ "$(readlink "$link" || true)" = "$app/ichr" ] || { echo "$link gehört zu etwas anderem und bleibt stehen." >&2; exit 1; }
fi
if [ -e "$app" ] && [ ! -f "$app/.ichr-paket" ]; then
  echo "$app wurde nicht von diesem Skript angelegt und bleibt stehen." >&2; exit 1
fi
if [ "${1:-}" = --entfernen ]; then
  rm -rf "$app"
  rm -f "$link" "$entry" "$icon"
  echo "Ichr ist entfernt. Deine Einstellungen in ~/.config/ichr sind noch da."
  exit 0
fi
[ $# = 0 ] || { echo "Aufruf: ./installieren.sh [--entfernen]" >&2; exit 1; }
[ "$here" != "$app" ] || { echo "Bitte aus dem entpackten Ordner starten." >&2; exit 1; }
[ "$(uname -m)" = x86_64 ] || { echo "Dieses Paket ist für x86_64." >&2; exit 1; }
missing=$(ldd "$here/ichr" 2>&1 | grep 'not found' || true)
if [ -n "$missing" ]; then
  echo "Dem System fehlt noch etwas:" >&2
  echo "$missing" >&2
  echo "Welche Pakete du brauchst, steht in LIESMICH.txt." >&2
  exit 1
fi

# Vulkan wird erst beim Start geladen, deshalb sieht ldd es nicht.
vulkan_loader() {
  # Unter Debian liegt ldconfig in /usr/sbin, das Benutzer oft nicht im PATH haben. Die 32 Bit Fassung hilft nicht.
  if PATH="$PATH:/usr/sbin:/sbin" ldconfig -p 2>/dev/null | grep -q 'libvulkan\.so\.1 .*x86-64'; then return 0; fi
  old_ifs=$IFS; IFS=:
  for dir in ${LD_LIBRARY_PATH:-}; do
    if [ -n "$dir" ] && [ -e "$dir/libvulkan.so.1" ]; then IFS=$old_ifs; return 0; fi
  done
  IFS=$old_ifs
  return 1
}
vulkan_driver() {
  # Sind diese Variablen gesetzt, sucht Vulkan nur dort. Die erste gilt vor der zweiten.
  places=${VK_DRIVER_FILES:-${VK_ICD_FILENAMES:-/usr/share/vulkan/icd.d:/etc/vulkan/icd.d:/usr/local/share/vulkan/icd.d}}
  old_ifs=$IFS; IFS=:
  for place in $places; do
    for file in "$place" "$place"/*.json; do
      case "$file" in *.i[36]86.json) continue ;; esac
      if [ -f "$file" ]; then IFS=$old_ifs; return 0; fi
    done
  done
  IFS=$old_ifs
  return 1
}
vulkan=
vulkan_loader || vulkan="libvulkan.so.1"
vulkan_driver || vulkan="${vulkan:+$vulkan und }ein Vulkan-Treiber"

mkdir -p "$HOME/.local/lib" "$HOME/.local/bin" "$share/applications" "$share/icons/hicolor/scalable/apps"
new=$(mktemp -d "$HOME/.local/lib/ichr.XXXXXX")
trap 'rm -rf "$new"' EXIT
cp -R "$here/." "$new/"
touch "$new/.ichr-paket"
chmod 755 "$new"
rm -rf "$app"
mv "$new" "$app"
trap - EXIT
ln -sf "$app/ichr" "$link"
cp "$here/ichr.svg" "$icon"
# Der volle Pfad, weil ~/.local/bin am Desktop oft fehlt.
sed "s|^Exec=.*|Exec=\"$app/ichr\" %f|" "$here/ichr.desktop" > "$entry"
echo "Ichr ist eingerichtet. Du findest es im Startmenü."
case ":$PATH:" in
  *":$HOME/.local/bin:"*) echo "Im Terminal: ichr ORDNER" ;;
  *) echo "Im Terminal: ~/.local/bin/ichr ORDNER" ;;
esac
if [ -n "$vulkan" ]; then
  echo >&2
  echo "ACHTUNG: Nicht gefunden: $vulkan." >&2
  echo "Ohne Vulkan öffnet Ichr kein Fenster. Welche Pakete du brauchst, steht in LIESMICH.txt." >&2
  echo "Liegt der Treiber bei dir an anderer Stelle, kannst du das übergehen." >&2
fi
