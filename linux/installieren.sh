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
